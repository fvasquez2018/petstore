package examples.pets;

import com.intuit.karate.junit5.Karate;

public class FindPetRunner {
    @Karate.Test
    Karate testFindPet(){
        return Karate.run("findPet").relativeTo(getClass());
    }
}
