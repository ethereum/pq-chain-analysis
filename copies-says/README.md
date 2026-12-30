# The parent's keys in `says` of 17,644 copy cards

`contract-fd1e02b4-fixed-gas-recovery`'s copies said that the parent's two keys are stored in them. `regen.py` runs `card()` of the fixed `tools/copies.py` (#6605) on each card with the reads the card already records, and writes only the `says` lines that come out different. It stops on a card when the tool refuses it, or when any other field or the public text would differ. `says_check.py BASE HEAD own` counts the changed lines of every file and compares each new address with the slot its own check reads.
