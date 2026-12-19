---
id: create3deployer-a2b9ed59-rotate-signer-before-migrating
format: 2
title: Module deployments stop if enough Create3 deployers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Each signed action needs signatures from the stored deployer set; the set itself changes only by
  those signatures.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2b9ed597a9a835c9c46987e947a9742a463e4b7'
  name: Create3Deployer
  code: verified
  code_url: https://etherscan.io/address/0xa2b9ed597a9a835c9c46987e947a9742a463e4b7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace each deployer key with addDeployer before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa2b9ed597a9a835c9c46987e947a9742a463e4b7'
  file: contracts/deployer/MultiSigDeployer.sol
  lines:
  - 45
  - 57
  has: nextAddr = dataHash.recover(signatures[i]);
  says: each signature is recovered with ECDSA and counted when it is a stored deployer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa2b9ed597a9a835c9c46987e947a9742a463e4b7'
  file: contracts/deployer/Create3Deployer.sol
  lines:
  - 79
  - 84
  has: function addDeployer(address _deployer, bytes[] memory signatures) external {
  says: the deployer set changes only through the same multisig
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold-now
  call: '0xa2b9ed597a9a835c9c46987e947a9742a463e4b7'
  fn: threshold()(uint256)
  is: 2
  says: two deployers must sign at the block
  for:
  - evidence-2
  - justification
  - what
- id: wallet-path
  source: '0xa2b9ed597a9a835c9c46987e947a9742a463e4b7'
  file: contracts/deployer/Create3Deployer.sol
  lines:
  - 147
  - 152
  has: function deployWallet(bytes32 _salt, bytes calldata creationCode) external returns (address) {
  says: an already-deployed module deploys wallets with no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2b9ed59, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 and the title: ''each deployment'' and ''Deployments stop'' are false, because deployWallet
    (Create3Deployer.sol 147-152) deploys a contract with no signature at all, gated only on the caller being a
    module deployed at its Create3 address; say module deployments.; what-2: ''deployments ... are refused'' overstates
    it, because an already-deployed module still deploys wallets through deployWallet without a signature; only
    deploy (modules) and the set-change functions are refused. (the card was edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Create3Deployer acts on a multisig deployer set: isValidSignatures recovers each signature with
    ECDSA and counts stored deployers to a threshold of 2, and addDeployer and removeDeployer change the set only
    through the same signatures. PQ-17 migration notice, severity moved from the study''s LOW to INFORMATIONAL.
    Correction from the refuter: deployWallet needs no signature and an already-deployed module keeps creating wallets,
    so the card now says module deployments and set changes stop, and carries a check for deployWallet. The draft
    was re-submitted and accepted with that correction.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignatures recovers each signature and counts stored deployers to a threshold of 2, and the set changes only through the same signatures"
  claims: "fb1693995d7c9333cc6b246c26b8caa9ddbb5ae7ef5d5b5227580eb0225fb7fa"
related: []
---

## What happens

Create3Deployer deploys modules and changes its deployer set on multisig: each action needs signatures that recover to stored deployers, two of them at the block. If enough deployers take real code, module deployments and set changes are refused; a deployed module still deploys wallets.

## Evidence

- [isValidSignatures](https://etherscan.io/address/0xa2b9ed597a9a835c9c46987e947a9742a463e4b7#code) recovers each signature with ECDSA and counts those in the stored deployer set.
- [addDeployer](https://etherscan.io/address/0xa2b9ed597a9a835c9c46987e947a9742a463e4b7#code) changes the set only through the same signatures, and the threshold is 2 at the block.

## Reviewer notes

### Mechanism

Create3Deployer inherits MultiSigDeployer: deployers is a mapping (MultiSigDeployer.sol line 18) and threshold a public counter (line 19). isValidSignatures (lines 45-57) recovers each signature with ECDSA (line 51) and counts the recoveries that are deployers until the threshold is reached. addDeployer (Create3Deployer.sol lines 79-84) and removeDeployer (lines 91-96) require that check before changing the set, and deployments use the same one. The constructor seeds the set (MultiSigDeployer.sol lines 26-33).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check compares ECDSA recovery with the deployer mapping and asks no signature check on the signers.
- Ruled out: another way to change the set: addDeployer and removeDeployer both require the multisig, and there is no owner.
- Ruled out: a closed path: the contract has no pause, and deployments and set changes are open to the deployers.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the deployers are plain accounts at the block.
- Ruled out: a closed deployment path: deployWallet (lines 147-152) needs no signature, so a module already deployed keeps creating wallets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
