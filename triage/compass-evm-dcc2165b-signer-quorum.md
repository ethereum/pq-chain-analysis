---
id: compass-evm-dcc2165b-signer-quorum
format: 2
title: "Compass bridge pays out on forgeable signatures of two thirds of its power"
status: candidate
severity: MEDIUM
justification: "Forged keys take all it holds; its three validators can sign the tokens out to a new bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  name: "Compass_EVM"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the validators send what it holds to a bridge that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  line: 105
  has: "return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)"
  says: "a signature counts when ecrecover returns the listed validator's address"
  for: [evidence-1, what, justification, action]
- id: "match"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  lines: [113, 119]
  has: "assert self.verify_signature(consensus.valset.validators[i], hash, sig), \"Invalid Signature\""
  says: "each signature must come from the validator at its place; one with v = 0 adds no power"
  for: [evidence-1, what, justification, action]
- id: "threshold"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  line: 13
  has: "POWER_THRESHOLD: constant(uint256) = 2_863_311_530 # 2/3 of 2^32"
  says: "two thirds of the power must sign"
  for: [evidence-1, what]
- id: "power"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  line: 120
  has: "assert cumulative_power >= POWER_THRESHOLD, \"Insufficient Power\""
  says: "less reverts"
  for: [evidence-1, what]
- id: "batch"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  lines: [195, 211]
  has: "self.check_validator_signatures(consensus, args_hash)"
  says: "submit_batch sends tokens after the signatures pass; it has no check of the caller"
  for: [what]
- id: "logic"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  lines: [168, 180]
  has: "self.check_validator_signatures(consensus, args_hash)"
  says: "submit_logic_call makes a call after the signatures pass; it has no check of the caller"
  for: [what]
- id: "rotate"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  lines: [141, 164]
  has: "self.check_validator_signatures(consensus, new_checkpoint)"
  says: "update_valset stores a new set after the current set's signatures pass"
  for: [evidence-2, what]
- id: "anyone"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  line: 137
  has: "# Anyone can call this function, but they must supply valid signatures"
  says: "the code states that anyone may send update_valset"
  for: [evidence-2, what]
- id: "depositev"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  lines: [191, 193]
  has: "self.last_event_id = event_id"
  says: "a deposit raises the event counter"
  for: [what]
- id: "set"
  call: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  data: "0x0ffc0bdb00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000008bcd6c5b6a76b0c4d381ba0648d4b343215a8ad8000000000000000000000000cfa3406843152bbb62d538cf80dfa3aa2b9b90360000000000000000000000001a77aaec913bef83990f14a50e885d599a1bc0e0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000055555555000000000000000000000000000000000000000000000000000000002aaaaaaa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Insufficient Power"
  says: "the set of three validators with 50%, 33.3% and 16.7% is the stored one; an unsigned batch stops only at the power check"
  for: [what]
- id: "last"
  tx: "0xc10b4d14df3b25e9cda7780d34366844cb4bcc4f696c332f2f4102bea1e2b614"
  ok: true
  says: "the last call that needed the signatures, in block 19,540,654"
  for: [evidence-3, justification, action]
- id: "title"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  line: 5
  has: "@title Compass-EVM"
  says: "the source is titled Compass-EVM; written Compass_EVM here because a name is an identifier"
  for: [name]
- id: "no-proxy"
  storage: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the implementation slot is empty: this code is not behind a proxy"
  for: [justification, notes]
- id: "no-upgrade"
  selector: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgrade function, so the ECDSA check stays"
  for: [justification, notes]
- id: "signer-1"
  nonce: "0x8bcd6c5b6a76b0c4d381ba0648d4b343215a8ad8"
  is: 9
  says: "validator 0x8bcd6c… has sent 9 transactions from its account"
  for: [notes]
- id: "signer-2"
  nonce: "0xcfa3406843152bbb62d538cf80dfa3aa2b9b9036"
  is: 12
  says: "validator 0xcfa340… has sent 12 transactions from its account"
  for: [notes]
- id: "signer-3"
  nonce: "0x1a77aaec913bef83990f14a50e885d599a1bc0e0"
  is: 9
  says: "validator 0x1a77aa… has sent 9 transactions from its account"
  for: [notes]
- id: "pay-any"
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  line: 211
  has: "assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), \"Tr fail\""
  says: "the signed batch sets the receivers and the amounts, with no cap"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- compass-evm-dcc2165b-rotate-signer-before-migrating
---

## What happens

This bridge sends the tokens it holds, and makes calls, when validators with two thirds of the power sign with ECDSA. Anyone sends the call. A quantum attacker who derives those keys can take everything, and install a validator set of its own.

## Evidence

- [The source](https://etherscan.io/address/0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b#code) compares each validator with the address ecrecover returns and needs two thirds of the power.
- [update_valset](https://etherscan.io/address/0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b#code) stores a new set after the current validators' signatures pass, whoever sends it.
- The [last signed call](https://etherscan.io/tx/0xc10b4d14df3b25e9cda7780d34366844cb4bcc4f696c332f2f4102bea1e2b614) was in April 2024.

## Reviewer notes

### Mechanism

check_validator_signatures requires ecrecover to return the validator at each place, adds its power and needs two thirds of 2^32. submit_batch pays tokens and submit_logic_call makes a call on those signatures; update_valset installs a new set on them. None reads the caller. No owner, no pause, no proxy. The last call that needed signatures ran in block 19,540,654. The validators can replace each other with update_valset; no function changes the ECDSA check. Rated MEDIUM (exposure rubric, step 3): the set has three validators, who can sign batches of the whole balance to any address, so the funds can move to a new bridge; the code itself can't change.

### Checks

- eth_getCode at block 26,700,000: 6,309 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b: verified, name Compass-EVM
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: none of the three functions reads the sender.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: re-rated CRITICAL to MEDIUM (step 3, the lead's ruling on live signers on #5187): three validators, a few parties, can sign the whole balance out to any address.
