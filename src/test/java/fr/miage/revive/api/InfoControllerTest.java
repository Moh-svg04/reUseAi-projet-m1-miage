package fr.miage.revive.api;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.Properties;

import org.junit.jupiter.api.Test;
import org.springframework.boot.info.BuildProperties;

/** Test unitaire : aucun contexte Spring, on instancie le contrôleur à la main. */
class InfoControllerTest {

    @Test
    void returnsNameAndVersionFromBuildProperties() {
        Properties props = new Properties();
        props.setProperty("name", "revive-back");
        props.setProperty("version", "1.2.3");
        InfoController controller = new InfoController(new BuildProperties(props));

        InfoDto info = controller.info();

        assertThat(info.name()).isEqualTo("revive-back");
        assertThat(info.version()).isEqualTo("1.2.3");
    }
}
