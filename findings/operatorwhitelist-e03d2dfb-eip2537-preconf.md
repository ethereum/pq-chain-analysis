---
id: operatorwhitelist-e03d2dfb-eip2537-preconf
format: 2
title: Mezo vault's operator whitelist checks BLS proofs of possession on chain
status: confirmed
severity: MEDIUM
justification: "Its five operator BLS keys gate the vault's verifier, and only BLS keys can join, so the fix is a new operator stack."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  name: "OperatorWhitelist"
  project: ditto-mezo
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe03d2dfb535662d2835210db5909291c8ccd78f9#code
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
  last: 2026-09-23
impact: funds-loss
action: "Move the operator set to post-quantum keys in a new whitelist and verifier."
evidence_level: source
checks:
- id: pop-constructor
  source: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  file: OperatorWhitelist.sol
  line: 49
  has: if (!BLS.verifyProofOfPossession(pubkeysG1[i], popsG2[i])) revert InvalidProofOfPossession();
  says: every operator in the genesis set passed an on-chain BLS proof of possession
  for: [what, evidence-1, action]
- id: pop-rotate
  source: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  file: OperatorWhitelist.sol
  line: 185
  has: if (!BLS.verifyProofOfPossession(p.pubkeyG1, p.popG2)) revert InvalidProofOfPossession();
  says: a proposed key rotation also needs a fresh on-chain proof of possession
  for: [justification, notes]
- id: pairing-precompiles
  source: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  file: BLS.sol
  line: 14
  has: address internal constant G1ADD = address(0x0b);
  says: the library's checks run on the EIP-2537 precompiles (0x0b, 0x0d, 0x0f, 0x11)
  for: [what, evidence-1]
- id: ops-count
  call: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  fn: operatorCount()(uint256)
  is: 5
  says: 5 operators are enrolled
  for: [justification, what, notes]
- id: ops-threshold
  call: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  fn: threshold()(uint256)
  is: 4
  says: 4 keys are the quorum the verifier asks for
  for: [what, notes]
- id: ops-active
  call: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  fn: activeBitmap()(uint256)
  is: 31
  says: all five operators are active
  for: [notes]
- id: verifier-consumer
  call: "0xc0dd691e7da580cd75e84ce789f5dea341d1ba21"
  fn: whitelist()(address)
  is: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  says: the vault's BLSVerifier reads its keys from this whitelist
  for: [justification, notes, evidence-2]
- id: guardian-2step
  source: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  file: OperatorWhitelist.sol
  line: 105
  has: function proposeOperator(address operator, bytes calldata pubkeyG1, bytes calldata popG2) external onlyGuardian {
  says: changing the set needs a guardian's proposal and a second guardian's confirmation
  for: [notes]
- id: team
  source: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  file: DualGuardian.sol
  line: 4
  has: Two-org guardian base (ratified whitelist model, plan v4
  says: the guardian base names the two orgs, Ditto and Mezo
  for: [project]
- id: no-upgrade
  selector: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the whitelist has no upgrade function"
  for: [justification, action, notes]
- id: no-proxy
  storage: "0xe03d2dfb535662d2835210db5909291c8ccd78f9"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "and is no EIP-1967 proxy"
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a27d0b-3716-73e5-a3da-fda4420b6c14"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds"
  claims: "fe60a5f492978e90a01a81b26b6314cd01d3333762cc90aa6061e6530343a9fd"
related: []
---

## What happens

The Ditto x Mezo vault's operator set lives here: five operators whose four-key aggregate BLS signature moves the vault's funds. Joining or rotating a key needs an on-chain BLS12-381 proof of possession on the EIP-2537 precompiles. The secrets follow from the public points; the fix is a new stack.

## Evidence

- The [constructor](https://etherscan.io/address/0xe03d2dfb535662d2835210db5909291c8ccd78f9#code) verified a proof of possession for every genesis operator on chain, and rotations repeat the check.
- The [verifier](https://etherscan.io/address/0xc0dd691e7da580cd75e84ce789f5dea341d1ba21#code) of the vault's signed tasks reads its keys and threshold from this whitelist.

## Reviewer notes

### Mechanism

The constructor and the propose-confirm pair (`proposeOperator` line 105, `confirmOperator` line 118, rotations line 170-185) check a BLS proof of possession through `BLS.verifyProofOfPossession` (src/libraries/BLS.sol line 324), which hashes to G2 with MAP_FP2_TO_G2 (0x11) and runs the pairing precompile 0x0f against the G1 pubkey. Views (`pubkeyAt`, `isActiveAt`, `threshold`, `activeBitmap`) feed the vault's BLSVerifier (0xc0dd6…1ba21), whose check gates the executor that moves the vault's user funds. The contract is not a proxy and has no upgrade function; set changes go through two guardians (Ditto 0xe7f6…22be, Mezo 0x4371…6167).

### Checks

- State at block 26,438,999: operatorCount 5, threshold 4, activeBitmap 0x1f.
- eth_getCode at block 26,438,999: 10,347 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; not a proxy: no DELEGATECALL opcode and no upgrade selector; owner() and admin() give no answer.
- A sibling deployment of the same code at 0x2d43a6d5 (census code e3edb6f1, 3 accounts) shows the same 5-of-4 set with guardians 0x0a2c…f3f5 and 0x0308…584c; it proposed a key rotation in July 2026. Its consumer was not identified.
- The value sits downstream: the vault's funds move on the verifier's check (see the BLSVerifier entry); this registry holds nothing.
- Team: the whitelist's DualGuardian base names the two orgs (dittoGuardian, mezoGuardian); the family's shared types at the verifier name the "Ditto x Mezo async MUSD vault".
- Sourcify/Blockscout/Routescan for 0xe03d2dfb535662d2835210db5909291c8ccd78f9: verified, name OperatorWhitelist
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-16: confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)): every check re-run at block 26438999; pattern (PQ-6) and LOW rating re-judged against the classical-exposure rubric (the PoP checks guard joining and rotation; through this registry nothing can be taken, and the funds impact is carried by the BLSVerifier card it feeds).
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): the fix is a new stack, as on its verifier's card blsverifier-c0dd691e. That another card carries the funds is no reason for LOW.
