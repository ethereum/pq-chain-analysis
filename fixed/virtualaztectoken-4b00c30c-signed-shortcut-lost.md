---
id: virtualaztectoken-4b00c30c-signed-shortcut-lost
format: 2
title: Signed beneficiary choice stops working for buyers with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a buyer moves its account to real code, and the direct call still sets the beneficiary.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  name: VirtualAztecToken
  code: verified
  code_url: https://etherscan.io/address/0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa04129571dacb1deb57cab6bba58e52e2b5cdf9b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 77
impact: liveness
action: Tell buyers whose accounts will take real code to set their beneficiary with setAtpBeneficiary, not a signature.
evidence_level: source
checks:
- id: sigfn
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 247
  has: function setAtpBeneficiaryWithSignature(
  says: the signed way to set a beneficiary; the function has no msg.sender check, so anyone can submit it
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 261
  has: address recoveredOwner = ECDSA.recover(digest, _signature.v, _signature.r, _signature.s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 262
  has: require(recoveredOwner == _owner, VirtualAztecToken__InvalidEIP712SetBeneficiarySiganture());
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: store-signed
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 269
  has: $atpBeneficiaries[_owner] = _beneficiary;
  says: the signed call stores the beneficiary for the signer
  for:
  - what
- id: screen-signed
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 265
  has: IWhitelistProvider($screeningProvider).verify(_beneficiary, _screeningData),
  says: the signed call needs the screening provider to approve the beneficiary
  for:
  - evidence-2
  - what
- id: direct
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 242
  has: $atpBeneficiaries[msg.sender] = _beneficiary;
  says: setAtpBeneficiary stores the beneficiary for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: screen-direct
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 238
  has: IWhitelistProvider($screeningProvider).verify(_beneficiary, _screeningData),
  says: the direct call makes the same screening check
  for:
  - action
  - evidence-2
- id: pending
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 317
  has: $pendingAtpBalances[_to] += _amount;
  says: a transfer from the auction credits the buyer a pending balance
  for:
  - what
- id: uses-beneficiary
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 390
  has: address atpBeneficiary = getATPBeneficiary(_beneficiary);
  says: the locked position is created for the stored beneficiary
  for:
  - what
- id: setter
  source: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  file: src/uniswap-periphery/VirtualAztecToken.sol
  line: 204
  has: function setScreeningProvider(address _screeningProvider) external override(IVirtualAztecToken) onlyOwner
    {
  says: only the owner replaces the screening provider
  for:
  - notes
- id: owner
  call: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  fn: owner()(address)
  args: []
  is: '0xa04129571dacb1deb57cab6bba58e52e2b5cdf9b'
  says: the owner who can replace the screening provider
  for:
  - notes
- id: provider
  storage: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  slot: '0xb'
  is: '0x000000000000000000000000fa3255dd643a58f58fedb68f917e893025becb10'
  says: the screening provider is set
  for:
  - what
- id: provider-code
  code: '0xfa3255dd643a58f58fedb68f917e893025becb10'
  is: contract
  says: the screening provider has code, so the screening call can succeed
  for:
  - what
- id: no-1271
  bytecode: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  has: 2c4d74fc
  absent: true
  says: nor through the shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: consumer
  call: '0xfa3255dd643a58f58fedb68f917e893025becb10'
  fn: consumer()(address)
  args: []
  is: '0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e'
  says: the screening provider names this token as its consumer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b00c30c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''the signed path is live'' rests only on the provider being set and having code; the
    provider has a consumer() guard (verify accepts only its consumer, set by its owner) and needs a Predicate attestation,
    neither read at the block. The card should read consumer() on 0xfa3255dd... (expect this token) and the Predicate
    manager before calling the path live, or say its state is not established. (the card was edited after this answer)'
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Signed beneficiary choice stops working
    for buyers with real code. The refuter disagreed on the live claim; after its answer (kept as refute-before-edit.json)
    a card check asked for the provider''s consumer; consumer() reads this token at the block, so the path is live;
    the second card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setAtpBeneficiaryWithSignature requires ECDSA.recover == _owner (VirtualAztecToken.sol:261-262), no ERC-1271; setAtpBeneficiary sets the same mapping for msg.sender (242); provider set, consumer is this token"
  claims: "777cb6633279ff981128ec198e854dd80127cc7f19043eec8d15885fccfb726a"
related: []
---

## What happens

Auction buyers choose who gets their locked tokens by a direct call or an ECDSA signature anyone can submit. A buyer whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. The path is live: the screening contract serves this token, given screening data per call.

## Evidence

- [setAtpBeneficiaryWithSignature](https://etherscan.io/address/0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e#code) recovers the signer with ECDSA, requires the named owner; no ERC-1271 path.
- [setAtpBeneficiary](https://etherscan.io/address/0x4b00c30ceba3f188407c6e6741cc5b43561f1f6e#code) sets the same beneficiary for the caller, after the same screening check.

## Reviewer notes

### Mechanism

setAtpBeneficiaryWithSignature (lines 247-271) checks the deadline, uses the owner's nonce, recovers the EIP-712 digest with OpenZeppelin ECDSA (261) and requires the result to equal _owner (262); the screening provider must approve the beneficiary (264-267); then the beneficiary is stored for _owner (269). setAtpBeneficiary (232-244) does the same for msg.sender with the same screening call. sweepIntoAtp creates the vesting position for the stored beneficiary, or the buyer itself when none is set (375-381, 389-405). Pending balances come from the auction's transfers (312-318).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature and no SignatureChecker; the bytecode holds neither 0x1626ba7e nor its shifted form.
- Ruled out: a proxy implementation unused at its own address: it has no initializer; its owner and its screening provider are set at this address.
- Ruled out: a pause, phase or cap on the signed path: none in lines 247-271; the state guard is the screening provider (slot 11, set by the owner at 204-208), whose consumer is this token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
