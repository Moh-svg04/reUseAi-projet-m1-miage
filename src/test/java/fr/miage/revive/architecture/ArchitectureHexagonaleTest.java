package fr.miage.revive.architecture;

import static com.tngtech.archunit.lang.syntax.ArchRuleDefinition.noClasses;

import com.tngtech.archunit.core.importer.ImportOption;
import com.tngtech.archunit.junit.AnalyzeClasses;
import com.tngtech.archunit.junit.ArchTest;
import com.tngtech.archunit.lang.ArchRule;

/**
 * Règles de dépendance de l'architecture hexagonale, vérifiées à chaque build :
 * les dépendances pointent toujours vers le domaine, jamais l'inverse.
 */
@AnalyzeClasses(packages = "fr.miage.revive", importOptions = ImportOption.DoNotIncludeTests.class)
class ArchitectureHexagonaleTest {

    @ArchTest
    static final ArchRule leDomaineNeDependQueDeJava = noClasses()
            .that().resideInAPackage("..domain..")
            .should().dependOnClassesThat().resideInAnyPackage(
                    "..application..", "..adapter..", "..config..", "org.springframework..", "jakarta..");

    @ArchTest
    static final ArchRule lApplicationIgnoreLesAdaptateursEtLeFramework = noClasses()
            .that().resideInAPackage("..application..")
            .should().dependOnClassesThat().resideInAnyPackage(
                    "..adapter..", "..config..", "org.springframework..", "jakarta..");

    @ArchTest
    static final ArchRule lesAdaptateursEntrantsNePassentPasParLaPersistance = noClasses()
            .that().resideInAPackage("..adapter.in..")
            .should().dependOnClassesThat().resideInAPackage("..adapter.out..");

    @ArchTest
    static final ArchRule lesAdaptateursSortantsNeConnaissentPasLeWeb = noClasses()
            .that().resideInAPackage("..adapter.out..")
            .should().dependOnClassesThat().resideInAPackage("..adapter.in..");

    /**
     * Règle propre à Revive : une feature n'utilise le socle commun que par ses ports d'entrée
     * (socle.application.port.in) et ses objets du domaine (socle.domain). Jamais ses services,
     * ses ports de sortie, ses adaptateurs (dont les entités JPA) ni sa configuration.
     */
    @ArchTest
    static final ArchRule lesFeaturesPassentParLesPortsDuSocle = noClasses()
            .that().resideOutsideOfPackage("fr.miage.revive.socle..")
            .should().dependOnClassesThat().resideInAnyPackage(
                    "fr.miage.revive.socle.application.service..",
                    "fr.miage.revive.socle.application.port.out..",
                    "fr.miage.revive.socle.adapter..",
                    "fr.miage.revive.socle.config..");
}
