---
id: bridge-e8b0d501-signer-quorum
format: 2
title: "TON bridge pays out on two of three oracles' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "Two forged keys unlock all tokens; the oracles can sign the tokens out to a new bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x77f70325050c611c79f0710bfb8cf9561a52549a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the oracles unlock the tokens to a bridge that checks post-quantum signatures."
evidence_level: source
checks:
- id: "quorum"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 123
  has: "signatures.length >= (2 * oracleSet.length + 2) / 3,"
  says: "a vote needs at least (2n+2)/3 signatures, two of three oracles"
  for: [evidence-1, what, justification, action]
- id: "not-enough"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 124
  has: "\"Not enough signatures\""
  says: "the vote reverts when there are too few signatures"
  for: [what]
- id: "isoracle"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 131
  has: "require(isOracle[signer], \"Unauthorized signer\");"
  says: "each signer must be a member of the oracle set"
  for: [evidence-1, what]
- id: "recover"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/SignatureChecker.sol"
  line: 36
  has: "ecrecover(prefixedHash, v, r, s) == sig.signer,"
  says: "each signature is recovered with ecrecover and must equal its signer"
  for: [what, justification, action]
- id: "pure"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/SignatureChecker.sol"
  line: 7
  has: "function checkSignature(bytes32 digest, Signature memory sig) public pure {"
  says: "the signature check is a pure function, so it makes no call to the signer"
  for: [what]
- id: "lock-open"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 143
  has: ") external payable nonReentrant {"
  says: "lock has no owner or signature gate"
  for: [what]
- id: "lock-take"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 151
  has: "IERC20(token).safeTransferFrom(msg.sender, address(this), amount);"
  says: "lock takes the sender's tokens into the bridge"
  for: [what]
- id: "unlock"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 177
  has: "IERC20(data.token).safeTransfer(data.receiver, data.amount);"
  says: "unlock sends the tokens out, after the vote in line 175"
  for: [what]
- id: "set"
  call: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  fn: "getFullOracleSet()(address[])"
  is: ["0x77f70325050c611c79f0710bfb8cf9561a52549a", "0xd9eecf2a096409b25b815d0bbf42c5f6db4bbbf4", "0x8c824b6ac8092da135f225e7870ee1e59e1de563"]
  says: "the oracle set is these three addresses at the block"
  for: [evidence-1, what]
- id: "vote"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 250
  has: "function voteForNewOracleSet("
  says: "the oracle set is replaced by voteForNewOracleSet"
  for: [evidence-2]
- id: "vote-quorum"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 256
  has: "_generalVote(_id, signatures);"
  says: "the new set needs the same quorum of current oracles"
  for: [evidence-2, what]
- id: "vote-apply"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 258
  has: "_updateOracleSet(oracleSetHash, newOracles);"
  says: "after the vote the new set is installed"
  for: [evidence-2]
- id: "set-write"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 296
  has: "oracleSet = newOracles;"
  says: "the stored oracle set is written in _updateOracleSet"
  for: [evidence-2]
- id: "ctor"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 77
  has: "_updateOracleSet(0, initialSet);"
  says: "the constructor sets the first oracle set"
  for: [evidence-2]
- id: "last"
  tx: "0x576ff4bbec647d09790a690575ee11115f443401e5060a578f6564a00d1245bf"
  ok: true
  says: "the last signed unlock, in block 21,102,969"
  for: [evidence-3, justification, action]
- id: "no-proxy"
  storage: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the implementation slot is empty: this code is not behind a proxy"
  for: [justification, notes]
- id: "no-upgrade"
  selector: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgrade function, so the ECDSA check stays"
  for: [justification, notes]
- id: "signer-1"
  nonce: "0x77f70325050c611c79f0710bfb8cf9561a52549a"
  is: 74
  says: "oracle 0x77f703… has sent 74 transactions from its account"
  for: [notes]
- id: "signer-2"
  nonce: "0xd9eecf2a096409b25b815d0bbf42c5f6db4bbbf4"
  is: 0
  says: "oracle 0xd9eecf… has sent 0 transactions from its account"
  for: [notes]
- id: "signer-3"
  nonce: "0x8c824b6ac8092da135f225e7870ee1e59e1de563"
  is: 0
  says: "oracle 0x8c824b… has sent 0 transactions from its account"
  for: [notes]
- id: "pay-any"
  source: "0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65"
  file: "contracts/Bridge.sol"
  line: 177
  has: "IERC20(data.token).safeTransfer(data.receiver, data.amount);"
  says: "the signed message sets the token, the receiver and the amount, with no cap"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridge-e8b0d501-rotate-signer-before-migrating
---

## What happens

This bridge holds tokens users locked for TON and unlocks them when two of its three oracles sign with ECDSA. Anyone sends the call. A quantum attacker who derives two oracle keys can unlock everything to any address.

## Evidence

- [The verified source](https://etherscan.io/address/0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65#code) needs two oracle signatures (line 123) and checks each against the oracle set (line 131).
- [Only a vote of its oracles changes the set](https://etherscan.io/address/0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65#code): voteForNewOracleSet checks the quorum (line 256) before replacing it (line 258).
- The [last signed unlock](https://etherscan.io/tx/0x576ff4bbec647d09790a690575ee11115f443401e5060a578f6564a00d1245bf) was in November 2024.

## Reviewer notes

### Mechanism

unlock (171-180) and mintERC20Jetton (182-221) run _generalVote (118-137): (2n + 2) / 3 signatures, two of three, each signer in oracleSet and in rising order, checked by ecrecover (SignatureChecker.sol 36). voteForNewOracleSet (250-259) replaces the set on the same quorum. The owner sets fees only. No proxy. The last unlock was in block 21,102,969. The oracles can replace each other; no function changes the ECDSA check. One oracle account has sent transactions. Rated MEDIUM (exposure rubric, step 3): two of the three oracles can sign unlocks of the whole balance to any address, so the funds can move to a new bridge; the code itself can't change.

### Checks

- eth_getCode at block 26,700,000: 16,380 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x77f70325050c611c79f0710bfb8cf9561a52549a
- Sourcify for 0xe8b0d501b45c8a2dec86b3ac1b308ce113511c65: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the owner replacing the oracles: only their vote does.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: re-rated CRITICAL to MEDIUM (step 3, the lead's ruling on live signers on #5187): two of three oracles, a few parties, can sign the whole balance out to any address.
