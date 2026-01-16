module counter_project::counter {

    use sui::object::{Self, UID};
    use sui::tx_context::TxContext;

    /// Objeto Counter
    struct Counter has key {
        id: UID,
        value: u64,
    }

    /// Cria um novo Counter com valor inicial 0
    public fun create(ctx: &mut TxContext): Counter {
        Counter {
            id: object::new(ctx),
            value: 0,
        }
    }

    /// Incrementa o contador em +1
    public fun increment(counter: &mut Counter) {
        counter.value = counter.value + 1;
    }

    /// Retorna o valor atual
    public fun get_value(counter: &Counter): u64 {
        counter.value
    }
}
