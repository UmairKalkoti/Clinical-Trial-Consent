module MyModule::ClinicalTrial {

    use std::vector;
    use aptos_framework::signer;

    /// Each clinical trial has a list of participants and a max capacity.
    struct Trial has key {
        max_participants: u64,
        participants: vector<address>,
    }

    /// Create a new clinical trial with a maximum number of participants.
    public fun create_trial(owner: &signer, max_participants: u64) {
        let trial = Trial {
            max_participants,
            participants: vector::empty<address>(),
        };
        move_to(owner, trial);
    }

    /// Register a participant to a specific trial.
    public fun register_participant(participant: &signer, trial_owner: address) acquires Trial {
        let trial = borrow_global_mut<Trial>(trial_owner);

        // Ensure we still have capacity
        assert!(vector::length(&trial.participants) < trial.max_participants, 1);

        // Add the new participant
        vector::push_back(&mut trial.participants, signer::address_of(participant));
    }
}
