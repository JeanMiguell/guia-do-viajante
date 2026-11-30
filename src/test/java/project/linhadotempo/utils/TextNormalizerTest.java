package project.linhadotempo.utils;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

/** Respostas de "complete a lacuna": acento, maiúscula e espaços não podem reprovar o aluno. */
class TextNormalizerTest {

    @Test
    void normalizaAcentosMaiusculasEEspacos() {
        assertEquals("astrolabio", TextNormalizer.normalize("  Astrolábio "));
        assertEquals("marechal deodoro", TextNormalizer.normalize("MARECHAL   Deodoro"));
    }

    @Test
    void consideraEquivalentesRespostasQueSoDiferemNaEscrita() {
        assertTrue(TextNormalizer.equivalent("bussola", "Bússola"));
        assertTrue(TextNormalizer.equivalent("Lei Aurea", "Lei Áurea"));
        assertTrue(TextNormalizer.equivalent("deodoro", "Deodoro"));
    }

    @Test
    void naoConsideraEquivalentesRespostasDiferentes() {
        assertFalse(TextNormalizer.equivalent("sextante", "Astrolábio"));
        assertFalse(TextNormalizer.equivalent("Dom Pedro II", "Deodoro"));
    }
}
