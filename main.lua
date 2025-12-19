local challenge = SMODS.Challenge {
    loc_txt = { name = "Step Hopper" },
    key = "StepHopper",
    apply = function(self)
        G.GAME.round_resets.blind_states.Big = 'Hide'
    end,
    calculate = function(self, context)
        if context.ending_shop then
            G.GAME.round_resets.blind_states.Big = 'Hide'
        end
        if context.skip_blind then
            G.GAME.round_resets.blind_states.Big = 'Hide'
            G.GAME.blind_on_deck = 'Boss'
            G.GAME.round_resets.blind_states.Boss = 'Select'
        end
    end,
    rules = {
        custom = {
            { id = "stephoppermyonlypurposeistext" }
        }
    }
}
