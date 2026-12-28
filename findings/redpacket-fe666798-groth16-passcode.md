---
id: redpacket-fe666798-groth16-passcode
format: 2
title: "RedPacket pays any packet to a forged BN254 passcode proof"
status: confirmed
severity: CRITICAL
justification: "A forged proof takes any packet; nobody can change the check, and a packet's creator cannot take the money back."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  name: "RedPacket"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Tell users to stop creating packets here, and deploy a contract whose passcode proofs are post-quantum."
evidence_level: executed
checks:
- id: verify
  source: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  file: RedPacket.sol
  line: 137
  has: "require(verifyProof(a, b, c, input), \"Failed verify proof\");"
  says: open pays only if a Groth16 proof of the passcode verifies
  for: [what, evidence-1, justification]
- id: pay
  source: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  file: RedPacket.sol
  line: 157
  has: "(IERC20(p.token)).safeTransfer(msg.sender, bonus);"
  says: open then sends the packet's tokens to the caller
  for: [what, evidence-1]
- id: pairing
  source: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  file: Verifier.sol
  line: 111
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what, action, notes]
- id: no-proxy
  storage: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes, justification]
- id: paid-out
  logs: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  topic: "0x98ae10cde2519298a29f9d069abdf1971fa4cceb70f49a01994333fe70c7cf10"
  from: 16760000
  to: 19400000
  count: 3
  says: the contract emitted one Withdraw for each of its three packets, and each left nothing to pay
  for: [notes]
- id: create-open
  source: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  file: "RedPacket.sol"
  lines: [66, 76]
  has: ") public payable returns (uint256) {"
  says: "anyone can create and fund a packet: create is public and asks only for a token, a count and an amount"
  for: [what, justification, action, evidence-2, notes]
- id: five-functions
  bytecode: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  has: "60003560e01c8063360794f71461004f5780635fdc92cc1461008c57806392661f5b146100c9578063dc537a0014610106578063f5c9d69e14610136575b600080fd5b"
  says: "the code answers five functions only: getRedPacket, isOpened, open, create and verifyProof"
  for: [what, justification, evidence-2, action, notes]
- id: no-owner
  selector: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  fn: "owner()"
  absent: true
  says: "it has no owner()"
  for: [justification, notes]
- id: fixed-key
  source: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  file: "Verifier.sol"
  lines: [178, 182]
  has: "function verifyingKey() internal pure returns (VerifyingKey memory vk) {"
  says: "the proof's verifying key is written in the code"
  for: [justification, notes]
- id: bound
  source: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  file: "RedPacket.sol"
  lines: [133, 136]
  has: "uint256(uint160(msg.sender))"
  says: "the proof's public inputs are the passcode hash and the caller"
  for: [what, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9a6564960598c7a1db5df747d293d732f00f5ff2/groth16-packet/README.md"
  says: "a fork run at this block: a forged proof takes a new packet of 1 ETH, and the unchanged verifier refuses it"
  for: [what, evidence-3, justification, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: paid-out shows three Withdraw logs each leaving nothing; the source pays a share of the packet and no packet has funds left."
  claims: "f919f99790f5821560e9f567c70531f9dbfcaeb6b64572196bcf8f44a8c860e7"
- who: "skylenet:T-01a2bcc5-a7da-72ae-b313-1e44bd3df342, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: RedPacket.sol/Verifier.sol show open checks a Groth16 proof via BN254 pairing, create is public, and the five-function code has no owner, upgrade or refund."
  claims: "5931737f339b9641bd82c9165f19ebf904bb1bbfff3ae578499dc94dd8c40737"
related: []
---

## What happens

Anyone can put ETH or tokens into a red packet. Its shares go to whoever proves, with a Groth16 proof on BN254, that they know its passcode. A quantum computer could forge that proof and open any packet. Nobody can change the contract, and a creator cannot take a packet back.

## Evidence

- In the [verified source](https://etherscan.io/address/0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f#code), open checks a passcode proof bound to the caller and then sends the caller a share of the packet.
- The [same code](https://etherscan.io/address/0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f#code) lets anyone create a packet, and has no function to change the check or return the money.
- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/9a6564960598c7a1db5df747d293d732f00f5ff2/groth16-packet/README.md), a forged proof takes a new packet of 1 ETH; the unchanged verifier refuses it.

## Reviewer notes

### Mechanism

create (RedPacket.sol 66-99) takes ETH or an ERC20 from any caller and stores a passcode hash (create-open). open (106-162) checks the packet's optional condition contract, marks the caller as having opened it, verifies a Groth16 proof with public inputs (passcodeHash, msg.sender) (bound, verify) and pays a share (pay). The proof ends in the BN254 pairing (pairing), against a verifying key fixed in the code (fixed-key). The path is open: the code has five functions and none pauses it (five-functions).

Rated CRITICAL (exposure rubric): a forged proof takes what users put in, and no fix exists. There is no owner, no upgrade and no refund, so neither a team nor a creator can protect a packet. The contract holds nothing now and its three packets were paid out (paid-out), which never lowers a rating (census on #5908, 2026-12-28).

### Checks

- Block 26,588,000. The fork run changes one thing: the verifier's delta point is set to its gamma point, a relation a quantum computer would compute for the real points. All the contract's code runs.
- A creator may name a condition contract that also has to accept the caller. A forged proof does not pass such a check by itself.
- Each of the three packets had one Withdraw that left nothing (paid-out).

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: fifth reading for #850: every packet is empty and the contract holds nothing, so a forged proof finds nothing
  to claim; confirmed LOW.
- 2026-12-28: LOW to CRITICAL (#5908, the census ruling of 00:53): LOW had rested on the packets being empty; anyone can create a new one, and nothing can fix or refund it.
