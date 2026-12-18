---
id: chainzokumanager-0301553c-rotate-signer-before-migrating
format: 2
title: Mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is recovered with ECDSA only; the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7'
  name: ChainZokuManager
  code: verified
  code_url: https://etherscan.io/address/0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x76de050980cbedbca6bec638637016ea5d467d7e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer address with setSignAddress before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7'
  file: contracts/ZokuByChainZoku/libs/Signature.sol
  line: 38
  has: return ECDSA.recover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", _hash)), _signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7'
  file: contracts/ZokuByChainZoku/libs/Signature.sol
  line: 19
  has: require(checkSignature(_hash, _signature) == signAddress
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7'
  file: contracts/ZokuByChainZoku/ChainZokuManager.sol
  line: 49
  has: signedNotUnique(_useMintPassValid(_burnCount, _internalIds), _signature)
  says: the mint function carries that modifier
  for:
  - what
- id: setter
  source: '0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7'
  file: contracts/ZokuByChainZoku/libs/Signature.sol
  line: 33
  has: function setSignAddress(address _signAddress) public virtual onlyOwnerOrAdmins
  says: the signer is replaced by setSignAddress, restricted to the owner or admins
  for:
  - action
  - justification
- id: owner
  call: '0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7'
  fn: owner()(address)
  is: '0x76De050980cbedBcA6bec638637016eA5D467d7e'
  says: the owner address
  for:
  - action
  - justification
- id: ownercode
  code: '0x76de050980cbedbca6bec638637016ea5d467d7e'
  is: empty
  says: the owner account holds no code
  for:
  - action
  - justification
- id: signer
  call: '0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7'
  fn: signAddress()(address)
  is: '0x85097C7eE2451C6a035B7DA79C3f897BdF5c2483'
  says: the stored signer
  for:
  - notes
- id: signercode
  code: '0x85097c7ee2451c6a035b7da79c3f897bdf5c2483'
  is: empty
  says: the signer account holds no code
  for:
  - notes
- id: signernonce
  nonce: '0x85097c7ee2451c6a035b7da79c3f897bdf5c2483'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: open
  call: '0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7'
  fn: mintIsOpen(string)(bool)
  args:
  - MINT_PASS
  is: 'false'
  says: the MINT_PASS mint reads closed
  for:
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
- who: r-0x0301553c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: the owner or an admin can reopen the window through setMint, so the card could say the closed
    state is restartable (the card was edited after this answer)'
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is recovered with ECDSA only; the owner can replace it.;
    the refuter was agree, with these remarks the reader accepted as wording or stated limits: minor: the owner
    or an admin can reopen the window through setMint, so the card could say the closed state is restartable. The
    wording the refuter or reviewer remarked on was fixed by the author after that answer and the reviewer accepts
    it later, so no new refuter was run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HolderMintPass uses signedNotUnique (ChainZokuManager.sol:49); checkSignature (Signature.sol:37-39) is ECDSA-only against signAddress; setSignAddress is onlyOwnerOrAdmins; mintIsOpen false read."
  claims: "48c528f6637f96bfbb227b3092a11573894466e85157d9c191ceda2e26948c46"
related: []
---

## What happens

A mint function accepts a signature only if ECDSA recovers the stored signer address. A signer account that takes real code stops matching. At the block the MINT_PASS mint reads closed (mintIsOpen returns false).

## Evidence

- [The signature modifier](https://etherscan.io/address/0x0301553cd6dbf8a7667ff02b256e00082d7b1ad7#code) compares the ECDSA recovery with the stored signer.

## Reviewer notes

### Mechanism

ecdsa shows the recovery, modifier the comparison with the stored signer, entry the function using it, setter who can replace the signer. signer holds the stored address; signercode and signernonce read its account; open reads mintIsOpen for MINT_PASS.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: ecdsa shows the recovery is ECDSA only, with no other branch in the check read by modifier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
