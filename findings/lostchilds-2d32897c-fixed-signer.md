---
id: lostchilds-2d32897c-fixed-signer
format: 2
title: LostChilds whitelist mints stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d32897c631154432f5cc4e08e5608f81ef16bf2'
  name: LostChilds
  code: verified
  code_url: https://etherscan.io/address/0x2d32897c631154432f5cc4e08e5608f81ef16bf2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb096ed13ac97a1931b8292dbdff5b5dbeaca07fe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code while whitelist mints are wanted, or deploy a new
  contract.
evidence_level: source
checks:
- id: recover
  source: '0x2d32897c631154432f5cc4e08e5608f81ef16bf2'
  file: LostChilds.sol
  lines:
  - 2424
  - 2429
  has: if(signerAddressWL != keccak256(
  says: WLMint recovers the signature with ECDSA and reverts unless it equals the stored whitelist signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wlstep
  source: '0x2d32897c631154432f5cc4e08e5608f81ef16bf2'
  file: LostChilds.sol
  line: 2421
  has: if(sellingStep != Step.WhitelistSale) revert StepNotLive();
  says: WLMint runs only in the whitelist phase
  for:
  - evidence-1
- id: decl
  source: '0x2d32897c631154432f5cc4e08e5608f81ef16bf2'
  file: LostChilds.sol
  line: 2359
  has: address private signerAddressWL;
  says: the whitelist signer is a private storage variable
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x2d32897c631154432f5cc4e08e5608f81ef16bf2'
  file: LostChilds.sol
  line: 2385
  has: signerAddressWL = _signerAddressWL;
  says: the constructor sets the whitelist signer; no other line writes it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x2d32897c631154432f5cc4e08e5608f81ef16bf2'
  slot: '0x9'
  is: '0x000000000000000000000000a5c0c8e29645dac017ace5b7e3e6322086e77cdc'
  says: the stored whitelist signer is 0xa5c0c8e2…
  for:
  - what
- id: signercode
  code: '0xa5c0c8e29645dac017ace5b7e3e6322086e77cdc'
  is: empty
  says: the signer's account has no code at the block, so its signatures count today
  for:
  - what
- id: state
  call: '0x2d32897c631154432f5cc4e08e5608f81ef16bf2'
  fn: sellingStep()(uint8)
  is: '2'
  says: the sale is in its public phase at the block
  for:
  - what
- id: setstep
  source: '0x2d32897c631154432f5cc4e08e5608f81ef16bf2'
  file: LostChilds.sol
  lines:
  - 2452
  - 2454
  has: function setStep(uint _step) external onlyOwner {
  says: the owner can set any sale step, including the whitelist phase
  for:
  - what
- id: owner
  call: '0x2d32897c631154432f5cc4e08e5608f81ef16bf2'
  fn: owner()(address)
  is: '0xb096ed13ac97a1931b8292dbdff5b5dbeaca07fe'
  says: the owner is set
  for:
  - what
- id: ownercode
  nonce: '0xb096ed13ac97a1931b8292dbdff5b5dbeaca07fe'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - what
- id: "who-sends"
  source: "0x2d32897c631154432f5cc4e08e5608f81ef16bf2"
  file: "LostChilds.sol"
  line: 2433
  has: "_mint(msg.sender, _quantity);"
  says: "WLMint acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2d32897c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: refuter agrees: LostChilds'' whitelist signer is written only in the constructor, so the issue is
    a fixed signer, not a rotatable one; WLMint is dormant in the public phase and the live owner can reopen it;
    INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WLMint (LostChilds.sol:2424-2429) requires signerAddressWL, written only in the constructor (2385); slot 9 holds the signer, sellingStep is 2 and setStep (2452) lets the owner reopen it."
  claims: "685276bdaa257e76d6b6d590a327cb25d7a555d62660677f71746cce6c0dffe0"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only the whitelist mint stops (sale is public; owner can reopen the whitelist step); nothing is held; the signer is constructor-set with no setter, so third-party holds."
  claims: "4ceb19541b76f136468600dc1132d3d8c8315d5e97a991488584ddb15a0273f4"
related: []
---

## What happens

LostChilds mints whitelist NFTs only with a signature from one signer key set at deployment; no function replaces it. The sale is in its public phase; the owner can reopen the whitelist phase. If the signer's account takes real code, whitelist mints fail. Allowlisted buyers cannot make it vouch.

## Evidence

- [WLMint](https://etherscan.io/address/0x2d32897c631154432f5cc4e08e5608f81ef16bf2#code) recovers the buyer's signature with ECDSA and requires the stored whitelist signer.
- [The constructor](https://etherscan.io/address/0x2d32897c631154432f5cc4e08e5608f81ef16bf2#code) is the only place that sets the whitelist signer.

## Reviewer notes

### Mechanism

WLMint (lines 2418-2434) requires sellingStep == WhitelistSale, supply below MAX_WL and the price, then recovers an eth_sign signature over msg.sender with OpenZeppelin ECDSA.recover and reverts NotWL unless it equals signerAddressWL (lines 2424-2429). signerAddressWL is private (line 2359), sits in storage slot 9 and is written only in the constructor (line 2385); no setter exists and the contract is not a proxy. At the block sellingStep is 2 (PublicSale), so WLMint reverts StepNotLive today, but the owner, an EOA, can call setStep(1) (lines 2452-2454) to reopen it; totalSupply 154 is below MAX_WL 777. The signer 0xa5c0c8e29645dac017ace5b7e3e6322086e77cdc has no code and nonce 0 at the block, so it can sign today. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: WLMint calls ECDSA.recover only (lines 2424-2429).
- Ruled out: a setter for the signer: signerAddressWL is assigned only at line 2385, in the constructor, so the old 'rotate' root issue does not fit; it is a fixed signer.
- Ruled out: path closed for good: the step is PublicSale, but the owner (EOA 0xb096ed13…, nonce 12) can set it back with setStep.
- Ruled out: a failure with nobody migrating: the recovery goes through the ecrecover precompile with all gas forwarded by Solidity; no fixed gas amount.
- Ruled out: copies: review/data/copies_at_block.tsv.gz and runs.tsv.gz list no proxies or copies of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
