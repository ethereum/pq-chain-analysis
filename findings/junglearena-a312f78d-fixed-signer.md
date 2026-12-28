---
id: junglearena-a312f78d-fixed-signer
format: 2
title: Whitelist minting stops for good if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  name: JungleArena
  code: verified
  code_url: https://etherscan.io/address/0xa312f78d56f088ca8f0ae2b451679f005e723590#code
  copies: 1
  upgradeable: 'no'
  admin: '0x543411076dfddb2bf7ffce35394c87866782c45f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code while whitelist mints are wanted, or open the public
  sale instead.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  file: JungleArena.sol
  lines:
  - 2414
  - 2419
  has: ).recover(signature)) revert("You are not in WL whitelist");
  says: WLMint recovers the signature with ECDSA and reverts unless it equals signerAddressWL
  for:
  - evidence-1
  - justification
  - what
- id: slot
  storage: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  slot: 16
  is: '0x0000000000000000000000006d5cffbcbef82b9e7e302a195ffdb282c188addb'
  says: the stored whitelist signer is 0x6d5c...addb
  for:
  - evidence-1
  - justification
  - what
- id: scode
  code: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: ctor
  source: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  file: JungleArena.sol
  line: 2384
  has: signerAddressWL = _signerAddressWL;
  says: the constructor sets the whitelist signer
  for:
  - evidence-2
  - justification
  - what
- id: nosetter1
  selector: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: setSignerAddressWL(address)
  absent: true
  says: no setSignerAddressWL function
  for:
  - evidence-2
  - justification
  - what
- id: nosetter2
  selector: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: setSigner(address)
  absent: true
  says: no setSigner function
  for:
  - evidence-2
  - justification
  - what
- id: nosetter3
  selector: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: setSignerAddress(address)
  absent: true
  says: no setSignerAddress function
  for:
  - evidence-2
  - justification
  - what
- id: trysetter
  call: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  data: '0xc6a34b47000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x543411076dfddb2bf7ffce35394c87866782c45f'
  reverts: true
  says: the owner's attempt to set a new whitelist signer reverts
  for:
  - evidence-2
  - justification
  - what
- id: sig-gate
  call: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: WLMint(uint256,bytes)()
  args:
  - 0
  - '0x601fe1346e26a700b2099884f19bc2aa10f4dd90e2c039a82fe12b9bda8d75f21dec4fd6f950cda32306eba2f0777f8386d5da79bbe637856337bb1e9dcd76dc1c'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0xa312f78d56f088ca8f0ae2b451679f005e723590':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: You are not in WL whitelist
  says: with the whitelist sale open, a signature from another key is refused
  for:
  - evidence-1
  - what
- id: step
  call: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: sellingStep()(uint8)
  is: 0
  says: the sale step is Before at the block
  for:
  - what
- id: wl-closed
  call: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: WLMint(uint256,bytes)()
  args:
  - 1
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: WL Mint not live.
  says: WLMint reverts at the block because the whitelist sale is not open
  for:
  - what
- id: setstep
  source: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  file: JungleArena.sol
  lines:
  - 2442
  - 2444
  has: function setStep(uint _step) external onlyOwner {
  says: the owner sets the sale step
  for:
  - action
  - what
- id: owner
  call: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: owner()(address)
  is: '0x543411076dfddb2bf7ffce35394c87866782c45f'
  says: the owner at the block
  for:
  - action
  - what
- id: ocode
  code: '0x543411076dfddb2bf7ffce35394c87866782c45f'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: setstep-owner
  call: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: setStep(uint256)()
  args:
  - 2
  from: '0x543411076dfddb2bf7ffce35394c87866782c45f'
  is: []
  says: the owner can set the step to WhitelistSale
  for:
  - action
  - what
- id: setstep-other
  call: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: setStep(uint256)()
  args:
  - 2
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot set the step
  for:
  - what
- id: supply
  call: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: totalSupply()(uint256)
  is: 90
  says: 90 tokens are minted at the block
  for:
  - what
- id: wlcap
  source: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  file: JungleArena.sol
  lines:
  - 2368
  - 2369
  has: uint private constant MAX_WL = 333;
  says: with MAX_PUBLIC 666, whitelist mints stop at 999 in all (line 2412)
  for:
  - what
- id: public
  source: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  file: JungleArena.sol
  lines:
  - 2394
  - 2405
  has: if(sellingStep != Step.PublicSale) revert("Public Mint not live.");
  says: publicSaleMint mints without a signature while the step is PublicSale
  for:
  - action
  - what
- id: pubcap
  source: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  file: JungleArena.sol
  line: 2398
  has: if(totalSupply() + _quantity > (MAX_PUBLIC)) revert("Max supply exceeded for public exceeded");
  says: public mints stop at 666 tokens in all
  for:
  - action
  - what
- id: no1271
  selector: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 call
  for:
  - notes
- id: allgas
  bytecode: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  has: 6020604051602081039080840390855afa
  says: the recovery's staticcall forwards all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: wlcap2
  source: '0xa312f78d56f088ca8f0ae2b451679f005e723590'
  file: JungleArena.sol
  line: 2412
  has: if(totalSupply() + _quantity > (MAX_PUBLIC + MAX_WL)) revert("Max supply exceeded for WL exceeded");
  says: whitelist mints stop at MAX_PUBLIC plus MAX_WL tokens
  for:
  - what
- id: "who-sends"
  source: "0xa312f78d56f088ca8f0ae2b451679f005e723590"
  file: "JungleArena.sol"
  line: 2423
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
- who: r-a312f78d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: fixed-signer candidate (open: who holds the signer key); constructor-only signer; owner''s public
    sale is another party and capped, so not PQ-19; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signerAddressWL is written only by the constructor (line 2384), the setter call reverts, and WLMint (2407-2424) is dormant at step 0, reopenable by the owner's setStep, as stated"
  claims: "13239ba05f5f63b4d8bb8d6eaed7888e81b9aa5698a52b33c9c1b1ce0cf81ffd"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WLMint (JungleArena.sol:2407-2424) needs ECDSA recover == the constructor-set signer (slot 16, no setter, no upgrade); dormant at step 0; the owner's public sale is a capped path on other terms."
  claims: "569a698cb492b5f2982978adc74c01a4db7b1d0784502c726020a9f3c22f0932"
related: []
---

## What happens

Whitelist mints need an ECDSA signature from one stored signer key that nothing replaces. If its account takes real code, they fail and allowlisted buyers can't make it vouch; the owner can open the unsigned public sale. The sale is shut now, with 909 of 999 tokens left.

## Evidence

- [WLMint](https://etherscan.io/address/0xa312f78d56f088ca8f0ae2b451679f005e723590#code) recovers the signature with ECDSA and reverts unless it matches the stored whitelist signer.
- [The constructor](https://etherscan.io/address/0xa312f78d56f088ca8f0ae2b451679f005e723590#code) sets the whitelist signer; no setter for it exists, and the contract is not upgradeable.

## Reviewer notes

### Mechanism

WLMint (lines 2407-2424) checks a price above 0, sellingStep equal to WhitelistSale, total supply plus quantity at most 999 and msg.value at least price times quantity, then recovers the EIP-191 signature over the caller's address with OpenZeppelin ECDSA.recover and reverts unless it equals signerAddressWL (storage slot 16, 0x6d5cffbcbef82b9e7e302a195ffdb282c188addb, an account with no code). The constructor (line 2384) sets that slot; calls of likely setter selectors revert. At the block sellingStep is 0 (Before), so WLMint reverts with WL Mint not live; with sellingStep overridden to WhitelistSale a signature from another key reverts with You are not in WL whitelist. setStep (lines 2442-2444, onlyOwner) sets the step; the owner 0x5434...c45f has no code and setStep(2) from it succeeds, while from another account it reverts. publicSaleMint (lines 2394-2405) mints without a signature while sellingStep is PublicSale, up to 666 tokens in all. Total supply is 90. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature(bytes32,bytes) is absent and WLMint uses ECDSA.recover only.
- Ruled out: a gas amount fixed in the code: the recovery's staticcall forwards all remaining gas.
- Ruled out: a key that is unset or already has code: slot 16 holds 0x6d5c...addb, an account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
