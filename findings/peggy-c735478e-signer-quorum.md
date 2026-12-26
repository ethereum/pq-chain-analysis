---
id: peggy-c735478e-signer-quorum
format: 2
title: "Halted bridge pays batches on its validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Forged keys pay out all tokens after a restart; the guardian can move them all by a direct call first."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  name: "Peggy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc735478ef7562ecc37662fc7c5e521eb835f9dab#code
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
  txs_90d:
  last:
impact: funds-loss
action: "Have the guardian move the tokens with panicHalt to a contract that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 66
  has: "return _signer == ecrecover(messageDigest, _v, _r, _s);"
  says: "each validator signature is recovered with ecrecover and compared with the validator's address"
  for: [evidence-1, what, justification, action]
- id: "skip"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 110
  has: "if (_v[i] != 0) {"
  says: "a validator with v = 0 is skipped and its power does not count"
  for: [what]
- id: "nomatch"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 114
  has: "\"Validator signature does not match.\""
  says: "a submitted signature that does not recover to the validator reverts the call"
  for: [what, justification, action]
- id: "threshold"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 129
  has: "cumulativePower > _powerThreshold,"
  says: "the signing validators' power must exceed the threshold"
  for: [evidence-1, what]
- id: "threshold-value"
  call: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  fn: "state_powerThreshold()(uint256)"
  is: 2863311530
  says: "the power threshold is 2,863,311,530"
  for: [what]
- id: "batch-sigs"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 275
  has: "checkValidatorSignatures("
  says: "submitBatch checks the validator signatures"
  for: [what]
- id: "valset-sigs"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 195
  has: "checkValidatorSignatures("
  says: "updateValset checks the current validators' signatures"
  for: [evidence-2, what]
- id: "payout"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 304
  has: "IERC20(_tokenContract).safeTransfer(_destinations[i], _amounts[i]);"
  says: "submitBatch pays tokens to the batch's destinations"
  for: [what, whose]
- id: "anyone"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  lines: [221, 222]
  has: "Anyone can call this function"
  says: "the source states that anyone may call submitBatch with the validators' signatures"
  for: [what]
- id: "rotate"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 140
  has: "function updateValset("
  says: "updateValset takes a new validator set and the current set's signatures"
  for: [evidence-2]
- id: "rotate-store"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 209
  has: "state_lastValsetCheckpoint = newCheckpoint;"
  says: "updateValset stores the new validator set's checkpoint"
  for: [evidence-2]
- id: "halted"
  call: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  fn: "halted()(bool)"
  is: true
  says: "the bridge is halted at the block"
  for: [what]
- id: "halt-guard"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 240
  has: "require(!halted, \"contract halted\");"
  says: "submitBatch reverts while the bridge is halted"
  for: [what]
- id: "valset-halt"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 156
  has: "require(!halted, \"contract halted\");"
  says: "updateValset reverts while the bridge is halted"
  for: [what]
- id: "toggle"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  lines: [351, 355]
  has: "halted = !halted;"
  says: "toggleHalt lets the guardian flip the halt"
  for: [what]
- id: "guardian"
  call: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  fn: "guardian()(address)"
  is: "0x70ad4814d105bfacc2426deb15b89626e9af53dd"
  says: "the guardian at the block"
  for: [what]
- id: "deposit"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 324
  has: "IERC20(_tokenContract).safeTransferFrom(msg.sender, address(this), _amount);"
  says: "sendToHub pulls the depositing user's tokens into the bridge"
  for: [whose]
- id: "no-proxy"
  storage: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the implementation slot is empty: this code is not behind a proxy"
  for: [justification, notes]
- id: "no-upgrade"
  selector: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgrade function, so the ECDSA check stays"
  for: [justification, notes]
- id: "last"
  tx: "0xdd33ecf84b1b78077fe198c97904126ba97665a5f147a274951ab376150071b8"
  to: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  ok: true
  says: "the last signed batch, in block 13,720,102"
  for: [evidence-3, notes]
- id: "v1"
  nonce: "0xc9056b69d23bea386a5cbf01a2788470a83faa5f"
  is: 25
  says: "the validator with the most power, 36.5%, has sent 25 transactions"
  for: [notes]
- id: "v2"
  nonce: "0x636f574e078ef8bda1b585e7fcd9c26da2c0fa55"
  is: 0
  says: "the second, 19.3%, has sent none"
  for: [notes]
- id: "v3"
  nonce: "0xfff6b1e147f594487e466ea8a49a63f2b895abde"
  is: 0
  says: "the third, 16.5%, has sent none"
  for: [notes]
- id: "sweep"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 377
  has: "token.safeTransfer(_safeAddress, token.balanceOf(address(this)));"
  says: "panicHalt sends the whole balance of the listed tokens to an address the guardian names"
  for: [justification, action, notes]
- id: "sweep-fn"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  line: 369
  has: "function panicHalt(address[] memory _tokenContracts, address _safeAddress) public {"
  says: "the function takes the tokens and that address from the guardian alone"
  for: [justification, action, notes]
- id: "batch-args"
  source: "0xc735478ef7562ecc37662fc7c5e521eb835f9dab"
  file: "Peggy.sol"
  lines: [233, 234]
  has: "address[] memory _destinations,"
  says: "a signed batch names its own amounts and destinations, so it can pay any address any amount"
  for: [what, notes]
- id: "guardian-eoa"
  code: "0x70ad4814d105bfacc2426deb15b89626e9af53dd"
  is: empty
  says: "the guardian is an account without code"
  for: [notes, action]
- id: "guardian-live"
  nonce: "0x70ad4814d105bfacc2426deb15b89626e9af53dd"
  is: 52
  says: "the guardian has sent 52 transactions"
  for: [notes, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkValidatorSignatures (66, 129) gates submitBatch, which pays any destinations (233, 304); halted is true; panicHalt (369-377) lets the guardian, a live account, sweep every token"
  claims: "2206646df219fbcd9e62658b4802eea084ca1b0f5d49ca337bce7969deebdbfe"
related:
- peggy-c735478e-rotate-signer-before-migrating
---

## What happens

This bridge pays out the tokens it holds when validators with enough power sign a batch with ECDSA. It is halted, and its guardian can restart it. A quantum attacker who derives those keys can then take everything and install its own validators.

## Evidence

- The [verified source](https://etherscan.io/address/0xc735478ef7562ecc37662fc7c5e521eb835f9dab#code) compares each validator's address with ecrecover and needs their power to exceed the threshold.
- [updateValset](https://etherscan.io/address/0xc735478ef7562ecc37662fc7c5e521eb835f9dab#code) stores a new validator set when the current set signs it.
- The [last signed batch](https://etherscan.io/tx/0xdd33ecf84b1b78077fe198c97904126ba97665a5f147a274951ab376150071b8) was in December 2021.

## Reviewer notes

### Mechanism

submitBatch (223-314) and updateValset (140-217) read no msg.sender, need !halted, match the given set to the stored checkpoint and call checkValidatorSignatures (93-133): ecrecover of the eth-signed hash must equal each signing validator, and their power must exceed the threshold. No proxy. The last batch was in block 13,720,102 (1 December 2021), from a set of 11 validators. Six of them, with 54.6% of the power, have sent transactions from their accounts; two thirds must sign. The validators can replace each other; no function changes the ECDSA check. The guardian halts and restarts, and panicHalt (369-379) lets it send every listed token to any address. Rated MEDIUM (exposure rubric, step 3, and the lead's ruling on live signers): a signed batch pays any destinations any amounts, but only after a restart; the guardian, an account without code that has sent 52 transactions, can sweep every token to a new contract with panicHalt; the code itself can't change.

### Checks

- eth_getCode at block 26,700,000: 7,647 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xc735478ef7562ecc37662fc7c5e521eb835f9dab: verified, name Peggy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the guardian replacing validators: it can halt, restart and sweep, not change the set.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rated CRITICAL in the first draft, MEDIUM since the lead's ruling on live signers on #5187 (step 3): the guardian, one operator, can move every token.
- 2026-12-25: read again for #5237 (skylenet): the ruling's question answered: a batch pays any address any amount once restarted, and the live guardian can sweep everything first; MEDIUM stands.
