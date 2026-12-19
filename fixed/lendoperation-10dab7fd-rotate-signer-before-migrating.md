---
id: lendoperation-10dab7fd-rotate-signer-before-migrating
format: 2
title: Token whitelist signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed whitelisting stops only if the signer's account takes real code; the owner's Safe can replace
  the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  name: LendOperation
  code: verified
  code_url: https://etherscan.io/address/0x10dab7fd24a298513d985c5305493733b4c1262d#code
  copies: 2
  family: ab40cf22a350a452fcc726294c1d836b
  upgradeable: 'no'
  admin: '0x38207c4961fcf6af22a47cea9109120a4b31823f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner diamond's Safe add a facet that calls updateBackendSigner, and replace the signer before
  it takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  file: src/opLend.sol
  line: 88
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: compare
  source: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  file: src/opLend.sol
  line: 64
  has: bool isValid = recovered == backendSigner;
  says: the recovered address must equal the stored backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: whitelist
  source: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  file: src/opLend.sol
  lines:
  - 50
  - 54
  has: whitelisted[user] = true;
  says: whitelistUser, open to anyone, whitelists the user when the signature is valid
  for:
  - evidence-1
  - what
- id: gate
  source: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  file: src/opLend.sol
  lines:
  - 91
  - 97
  has: require(whitelisted[to] == true, "Destination address is not whitelisted");
  says: transfers require both addresses to be whitelisted
  for:
  - what
- id: setter
  source: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  file: src/opLend.sol
  lines:
  - 46
  - 48
  has: function updateBackendSigner(address newSigner) public onlyOwner {
  says: the owner can replace the backend signer
  for:
  - action
  - evidence-2
  - justification
- id: mintpath
  source: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  file: src/opLend.sol
  lines:
  - 32
  - 36
  has: whitelisted[to] = true;
  says: the owner's mint whitelists the receiver without a signature
  for:
  - what
- id: slot
  storage: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  slot: '0xa'
  is: '0x000000000000000000000000499603a70dc410c50a435d0cd40c656bef4685fd'
  says: backendSigner, slot 10, is 0x499603a70dc410c50a435d0cd40c656bef4685fd
  for:
  - what
- id: signercode
  code: '0x499603a70dc410c50a435d0cd40c656bef4685fd'
  is: empty
  says: the stored signer has no code at the block
  for:
  - what
- id: owner
  call: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  fn: owner()(address)
  is: '0x38207c4961fcf6af22a47cea9109120a4b31823f'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x38207c4961fcf6af22a47cea9109120a4b31823f'
  is: contract
  says: the owner is a contract
  for:
  - evidence-2
- id: supply
  call: '0x10dab7fd24a298513d985c5305493733b4c1262d'
  fn: totalSupply()(uint256)
  is: '354176763497'
  says: the token has a supply at the block, so the address is in use
  for:
  - notes
- id: ownerdiamond
  selector: '0x38207c4961fcf6af22a47cea9109120a4b31823f'
  fn: diamondCut((address,uint8,bytes4[])[],address,bytes)
  says: the owner is an EIP-2535 diamond (diamondCut in its code)
  for:
  - action
  - evidence-2
  - justification
- id: facet-route
  call: '0x38207c4961fcf6af22a47cea9109120a4b31823f'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x898cdb86'
  is: '0xAC3FC66A4BfA086B9f888cDb6e5f46bA7459E517'
  says: the diamond's updateBackendSigner runs facet 0xAC3F
  for:
  - action
- id: facet-store
  bytecode: '0xac3fc66a4bfa086b9f888cdb6e5f46ba7459e517'
  has: 7f59e0e729f2834cb0c17527364da274fd4616a74109d139d3cbf722794f6d3ac45416177f59e0e729f2834cb0c17527364da274fd4616a74109d139d3cbf722794f6d3ac4555f80f3
  says: its updateBackendSigner handler loads, masks and stores the diamond's own slot ...3ac4 and returns, with
    no call
  for:
  - notes
- id: diamond-owner
  call: '0x38207c4961fcf6af22a47cea9109120a4b31823f'
  fn: owner()(address)
  is: '0xC11f4C91a201461a22EEE735E7EF6f07cdecEcbF'
  says: the diamond's owner
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0xc11f4c91a201461a22eee735e7ef6f07cdececbf'
  fn: getThreshold()(uint256)
  is: '2'
  says: the diamond's owner is a Safe with threshold 2
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-10dab7fd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2/action/justification: the owner diamond cannot call the token''s updateBackendSigner;
    its own updateBackendSigner only writes its storage. The card should say the diamond''s owner (a 2-of-3 Safe)
    must add a facet by diamondCut that calls the token''s updateBackendSigner, then rotate the signer (the card
    was edited after this answer)'
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LendOperation is a LayerZero OFT token that moves only between whitelisted addresses; whitelistUser
    accepts an ECDSA signature from one stored backend signer (slot 10, an account with no code) with no ERC-1271
    path. It breaks only if that signer''s account moves to real code, so it is a migration notice: INFORMATIONAL,
    PQ-17 (was LOW). The owner can still whitelist by minting. Correction on the refuter''s objection: the token''s
    owner is an EIP-2535 diamond whose own updateBackendSigner only writes the diamond''s storage, so it has no
    ready route to the token''s setter; I rewrote the justification, action and second Evidence bullet to say the
    diamond''s owner, a Safe with threshold 2, must first add a facet by diamondCut that calls the token''s updateBackendSigner,
    and added the refuter''s checks (diamondCut selector, facet routing, the diamond''s owner and the Safe''s threshold)
    and a sentence to the mechanism. The rest of the card held.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistUser compares ecrecover with backendSigner (src/opLend.sol:64,88), onlyOwner updateBackendSigner (46-48) rotates it; signer, owner diamond, Safe threshold read at block"
  claims: "ab9a19fb35e239882d5ead2a62f526586ab311e330db86f4e45a1e46dfba14be"
related: []
---

## What happens

This token moves only between whitelisted addresses. Anyone can whitelist an address with a backend signer's ECDSA signature; that signer has no code at the block. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can still whitelist by minting.

## Evidence

- [whitelistUser](https://etherscan.io/address/0x10dab7fd24a298513d985c5305493733b4c1262d#code) recovers the signature with ecrecover and requires it to equal the stored backendSigner.
- [updateBackendSigner](https://etherscan.io/address/0x10dab7fd24a298513d985c5305493733b4c1262d#code) is for the owner only; the owner is a diamond contract run by a Safe that needs 2 signatures.

## Reviewer notes

### Mechanism

whitelistUser (src/opLend.sol lines 50-54) calls verifySignature (lines 56-71): it rejects a used nonce, hashes the user and nonce with the eth-signed prefix, recovers the signer with ecrecover (line 88) and compares it with backendSigner (line 64); on a match it marks the nonce used and whitelisted[user] is set. transfer and transferFrom (lines 91-109) and the LayerZero debit (line 150) require whitelisted addresses. backendSigner sits in slot 10 (after the Ownable, ERC20 and OFT variables), which holds 0x499603a70dc410c50a435d0cd40c656bef4685fd, an account with no code and nonce 0 at the block (presumed live). updateBackendSigner (lines 46-48) is onlyOwner; owner() is 0x38207c4961fcf6af22a47cea9109120a4b31823f, an EIP-2535 diamond (diamondCut in its code) whose owner is the Safe 0xC11f4C91a201461a22EEE735E7EF6f07cdecEcbF (threshold 2). The diamond's own updateBackendSigner selector routes to facet 0xAC3FC66A4BfA086B9f888cDb6e5f46bA7459E517, whose handler stores the diamond's own signer slot and makes no call, so the diamond has no ready route to the token's setter: the Safe must first add a facet by diamondCut that calls it. The owner can also whitelist any address through mint (lines 32-36, which sets whitelisted[to]) and LayerZero credits whitelist the receiver (line 174).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifySignature has none (lines 56-89).
- Ruled out: a gas amount fixed for the recovery: ecrecover is called as a Solidity builtin with all gas (line 88), so nothing breaks with nobody migrating.
- Ruled out: a proxy or unused implementation: the address is not a proxy, the tool read no proxy slots, and it has a supply of 354,176.763497 tokens at the block.
- Ruled out: a signature another party relies on later: the signature is checked in the same call that whitelists, so this is not a rechecked signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
