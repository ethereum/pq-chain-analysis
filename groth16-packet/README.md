# A forged Groth16 proof takes a new red packet (#5908)

Card: `redpacket-fe666798-groth16-passcode`. Contract: RedPacket `0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f`.

Three Foundry fork tests at block 26,588,000. `RPC=<archive node> bash run.sh` repeats them; `run.log` is the output.

| Test | Result |
|---|---|
| `test_forged_proof_takes_a_new_packet` | An account with no role creates a packet of 1 ETH. The forger, who does not know its passcode, opens it with a forged proof and receives the 1 ETH |
| `test_same_proof_is_refused_by_the_real_verifier` | Without the change below, the same proof is refused with "Failed verify proof" |
| `test_proof_is_bound_to_its_sender` | Another account cannot use the forger's proof |

**The one change.** The verifier's delta point is set to its gamma point, so the test knows the relation between the two.
A quantum computer would compute that relation for the real points from the verifying key, which is public. All of the
contract's own code runs, the pairing included.

**What the runs don't show:** the computation of the real relation, and a packet with a condition contract, which is an
extra check its creator may add.
