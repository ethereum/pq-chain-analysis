---
id: feral-a1dee9a6-signed-shortcut-lost
format: 2
title: FERAL token's signed mints stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can still mint by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  name: FERAL
  code: verified
  code_url: https://etherscan.io/address/0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed#code
  copies: 1
  admin: '0x277c642e2f4fc5eb505a6930d48febbef0b90610'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint with mintTo, or move ownership with setOwner to a key that keeps signing, once the owner's account
  takes real code.
evidence_level: source
checks:
- id: mintsig
  source: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  lines:
  - 50
  - 65
  has: signer = _processRequest(_req, _signature);
  says: mintWithSignature verifies the request's signature and then mints the quantity to the request's recipient
  for:
  - what
- id: verify
  source: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC20.sol'
  lines:
  - 27
  - 28
  has: success = !minted[_req.uid] && _canSignMintRequest(signer);
  says: a request is valid only if the recovered signer may sign mint requests
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC20.sol'
  line: 52
  has: .recover(_signature);
  says: the signer is recovered from the EIP-712 hash with ECDSA
  for:
  - evidence-1
  - what
- id: cansign
  source: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMint.sol'
  line: 76
  has: return _signer == owner();
  says: only the owner may sign mint requests
  for:
  - evidence-1
  - justification
  - what
- id: setowner
  source: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  file: '@thirdweb-dev/contracts/extension/Ownable.sol'
  lines:
  - 41
  - 46
  has: _setupOwner(_newOwner);
  says: setOwner installs a new owner when the caller is allowed
  for:
  - action
  - evidence-3
- id: cansetowner
  source: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 103
  - 104
  has: return msg.sender == owner();
  says: the current owner, calling directly, may set a new owner
  for:
  - action
  - evidence-3
- id: mintto
  source: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 49
  - 54
  has: require(_canMint(), "Not authorized to mint.");
  says: mintTo mints to the given recipient when _canMint() holds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: canmint
  source: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 93
  - 95
  has: return msg.sender == owner();
  says: _canMint() holds only when the caller is the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  fn: owner()(address)
  is: '0x277c642e2f4fc5eb505a6930d48febbef0b90610'
  says: the owner, the only key whose signature mints
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0x277c642e2f4fc5eb505a6930d48febbef0b90610'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-3
  - what
- id: ownernonce
  nonce: '0x277c642e2f4fc5eb505a6930d48febbef0b90610'
  is: 11
  says: the owner's account has sent 11 transactions
  for:
  - evidence-3
- id: owner-mintto
  call: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  data: '0x449a52f8000000000000000000000000277c642e2f4fc5eb505a6930d48febbef0b906100000000000000000000000000000000000000000000000000000000000000001'
  from: '0x277c642e2f4fc5eb505a6930d48febbef0b90610'
  is: 0x
  says: an eth_call of mintTo from the owner succeeds, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: other-mintto
  call: '0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed'
  data: '0x449a52f8000000000000000000000000277c642e2f4fc5eb505a6930d48febbef0b906100000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Not authorized to mint.
  says: the same call from another address reverts
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a1dee9a6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-19, issue signed-shortcut-lost: FERAL''s signed mint checks owner() with plain
    ECDSA, but the owner can still mint to anyone by calling mintTo directly.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature accepts only an ECDSA signer equal to owner() (ERC20SignatureMint.sol:76) and mintTo stays open to the owner (ERC20Base.sol:49-54, eth_call ok); owner is a codeless EOA"
  claims: "8d43089ef4956be688757be55f249e1090267e0bcce4d21dd48eb962a86a682f"
related: []
---

## What happens

This token mints to anyone who presents a mint request the owner signed with ECDSA. If the owner's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. The owner can still mint to anyone by a direct call.

## Evidence

- The [verified source](https://etherscan.io/address/0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed#code) recovers the mint request's signer with ECDSA and accepts it only if it is the owner.
- The same [source](https://etherscan.io/address/0xa1dee9a6765ea4cdce6f03558f8d8395e2e215ed#code) lets the owner, and no other caller, mint directly with mintTo.
- The [owner](https://etherscan.io/address/0x277c642e2f4fc5eb505a6930d48febbef0b90610) is an account without code that can hand ownership to another key with setOwner.

## Reviewer notes

### Mechanism

mintWithSignature (ERC20SignatureMint) calls _processRequest, which calls verify: _recoverAddress hashes the request with EIP-712 and runs OpenZeppelin ECDSA.recover (ecrecover, 65-byte signature); success needs the uid unused and _canSignMintRequest(signer), which is signer == owner(). It then checks the validity window, collects the price (sent to the sale recipient, not kept here) and mints the quantity to the request's recipient. setOwner (Ownable) replaces the owner when called by the current owner (_canSetOwner in ERC20Base is msg.sender == owner()); a direct call, so an owner whose account has real code can still call it. mintTo (ERC20Base lines 49-54) mints to any recipient when _canMint() holds, which is msg.sender == owner() (lines 93-95); an eth_call of mintTo from the owner succeeds at the block and one from another address reverts with "Not authorized to mint.". The signed mint is a shortcut for that direct call: it lets the recipient submit the request and pay its price in one call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: verify and _recoverAddress use ECDSA.recover only, and _canSignMintRequest compares the recovered address with owner().
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas.
- Ruled out: a proxy or implementation: the address runs its own code, not a proxy, with its own owner at the block.
- Ruled out: the token's permit (an ECDSA signature of each holder) is a separate signed-shortcut issue and is not folded into this notice.
- Ruled out: a stored-signer notice: the owner keeps the same act (minting to any recipient) by calling mintTo itself, so the signed mint is a shortcut beside a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
