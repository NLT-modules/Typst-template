"""Bouw beide voorbeelden en controleer de PDF-uitvoer met PyMuPDF."""
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

import pymupdf

ROOT = Path(__file__).resolve().parents[1]


def spans(page):
    return [
        span
        for block in page.get_text("dict", flags=0)["blocks"]
        for line in block["lines"]
        for span in line["spans"]
    ]


def controleer(pad, myst=False):
    with pymupdf.open(pad) as pdf:
        assert len(pdf) == 8, (pad, len(pdf))
        tekst = [" ".join(p.get_text().split()) for p in pdf]
        assert tekst[1].startswith("Colofon") and tekst[2].startswith("Voorwoord")
        assert tekst[3].startswith("INHOUDSOPGAVE")
        assert "Paragraaftitel" not in tekst[3] and "Werkwijze" not in tekst[3]
        assert {2, 4, 5, 6} <= {link["page"] for link in pdf[3].get_links()}
        assert not tekst[-1] and pdf[-1].get_drawings()
        for i, page in enumerate(pdf, 1):
            assert abs(page.rect.width - 595.28) < 0.1
            assert abs(page.rect.height - 841.89) < 0.1
            voet = [s for s in spans(page) if s["origin"][1] > 783]
            if 4 <= i <= 7:
                assert len(voet) == 1 and voet[0]["text"] == str(i), (i, voet)
                x = voet[0]["origin"][0]
                assert (x > 500 if i % 2 else x == 72), (i, x)
            else:
                assert not voet, (i, voet)
        for nr in (1, 2, 3):
            inhoud = spans(pdf[nr + 3])
            assert any(s["color"] == 0xE45926 and s["size"] == 24 for s in inhoud)
            # Typst kan het eerste cijfer samen met een woordverbinder opslaan.
            cijfers = "".join(
                chr(code)
                for regel in pdf[nr + 3].get_texttrace()
                if regel["size"] == 12 and tuple(round(c * 255) for c in regel["color"]) == (24, 29, 68)
                for code, *_ in regel["chars"]
            ).replace("\u2060", "")
            assert cijfers.startswith(f"{nr}.1"), (nr, cijfers)
        if myst:
            assert "Figuur 1.1" in tekst[4] and "Tabel 2.1" in tekst[5]
            assert "Vraag 1.2" in tekst[5] and "Vraag 2.1" in tekst[6]
            assert {4, 5} <= {link["page"] for link in pdf[6].get_links()}
        else:
            assert "Tabel 1.1" in tekst[5] and "Figuur 3.1" in tekst[6]
            assert "Let op" in tekst[5] and "Theorie in twee kolommen" in tekst[5]
    print(f"Gecontroleerd: {pad.name}")


if __name__ == "__main__":
    with TemporaryDirectory() as tmp:
        for naam, opties in (("leerling", []), ("ingebouwd", ["--ignore-system-fonts"])):
            doel = Path(tmp) / f"{naam}.pdf"
            subprocess.run(["typst", "compile", *opties, "leerling.typ", doel], cwd=ROOT, check=True)
            controleer(doel)
    subprocess.run(["myst", "build", "--typst"], cwd=ROOT / "example", check=True)
    controleer(ROOT / "example/exports/nlt-leerling.pdf", myst=True)
