
#[allow(unused_field)]
module clinical_record::clinical_record {
    //use sui::object;
    use std::string::String;
    use std::vector;
    use sui::object::{Self, UID};
    use sui::tx_context::{Self, TxContext};
    use sui::transfer;
    use sui::address;

    // Errors:
    const NOT_THE_OWNER: u64 = 0;

    /// A capability that can be used to perform admin operations on a patient
    public struct AdminCap has key, store {
        id: UID,
    }

    /// A record will be independently stored in the blockchain and cannot be updated
    /// The PatientRecords object will hold a list of the record adresses to read them.
    public struct Record has key, store {
        id: UID,
        patient: address, //owner of the record
        time_issued: u64,
        title: String,
        symptoms: String,
        diagnosis: String,
        comment: String,
    }

    /// A Patient holds a vector with the addresses for all the records.
    public struct PatientRecords has key {
        id: UID,
        records: vector<UID>, // addreseses of the records
    }

    /// Only this module will be able to initalize a patient records
    fun init(ctx: &mut TxContext) {
        transfer::transfer(AdminCap { id: object::new(ctx) }, tx_context::sender(ctx));
    }

    /// Only this module, owned by the patient, will be able to create its owned list of redords or update it.
    public entry fun create_patient_records_list(_: &AdminCap, ctx: &mut TxContext) {
        let recordsObj = PatientRecords {
            id: object::new(ctx),
            records: vector::empty<UID>(),
        };
        // Transfer the ownership of the records object to the AdminCap
        transfer::transfer(recordsObj, tx_context::sender(ctx));
    }

    public entry fun update_patient_records_list(_: &AdminCap, ctx: &mut TxContext) {

    }

    #[test_only]
    public fun init_for_testing(ctx: &mut TxContext) {
        init(ctx);
    }

}