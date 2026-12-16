---
id: londonburnminter-7d228cba-rotate-signer-before-migrating
format: 2
title: Noble airdrop mints stop if the airdrop key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the airdrop key moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  name: LondonBurnMinter
  code: verified
  code_url: https://etherscan.io/address/0x7d228cbabd427272365a6ce4372225074a7e04aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5766ab511a204c34661e85af5ba498e2e715a420'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new airdrop authority with setAirdropAuthority before the current key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  file: contracts/utils/Signature.sol
  line: 27
  has: return ecrecover(messageHash, v, r, s) == _address;
  says: the recovered address is compared with the expected signer, ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  file: contracts/LondonBurnNoble.sol
  lines:
  - 40
  - 46
  has: return isSigned(airdropAuthority, signedHash, v, r, s);
  says: verifyAirdrop checks the signature against the stored airdropAuthority
  for:
  - evidence-1
  - justification
  - what
- id: noble
  source: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  file: contracts/LondonBurnNoble.sol
  line: 53
  has: require(verifyAirdrop(_msgSender(), nobility, signature), "Noble mint is not valid");
  says: mintNobleType requires the airdrop authority's signature of the caller and rank
  for:
  - what
- id: setter
  source: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  file: contracts/LondonBurnNoble.sol
  lines:
  - 36
  - 38
  has: function setAirdropAuthority(address _airdropAuthority) external onlyOwner {
  says: the owner replaces the airdrop authority
  for:
  - action
  - evidence-2
  - justification
- id: rotate
  call: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  data: '0xf63742b4000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x5766ab511a204c34661e85af5ba498e2e715a420'
  is: 0x
  says: setAirdropAuthority called by the owner at the block succeeds
  for:
  - action
  - evidence-2
  - justification
- id: notowner
  call: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  fn: setAirdropAuthority(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot replace the authority
  for:
  - notes
- id: owner
  call: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  fn: owner()(address)
  is: '0x5766ab511a204c34661e85af5ba498e2e715a420'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x5766ab511a204c34661e85af5ba498e2e715a420'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe with threshold 2
  for:
  - evidence-2
- id: owners
  call: '0x5766ab511a204c34661e85af5ba498e2e715a420'
  fn: getOwners()(address[])
  is:
  - '0xdf798b09951d4aa306bc3375209c4145c6871e8e'
  - '0x70c6639ffdb4761e3d7ad0c0c7a42427b80ce54a'
  - '0xba8ace572664fbb5d19888edc68bd8ff2377cc60'
  - '0x5932487b301f9fc391f93c081002f31697953421'
  - '0xd77da5d8845b3c3395bba3dcb6068fa3cd8b86f9'
  - '0xdf5b0e3887ec6cb55c261d4bc051de8dbf7d8650'
  - '0x206f3830a70514d04d19ae274c1905ae267b19b0'
  - '0xda9edcc3cf66bc18050db55d376407cf85e0617b'
  - '0xf8620fce84fe1f21a1961cb30574d1a9704f024a'
  - '0x8bfd22d7fa34839447af3b4ed35b847de5882dc5'
  - '0x96804a3758bed8b134cd0bab838ac5b0c599c6ba'
  - '0x7c849375786fae5e4984f50eea47360d75660a31'
  says: the Safe has 12 owners
  for:
  - notes
- id: authority
  call: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  fn: airdropAuthority()(address)
  is: '0x7582fe6f0035b4f2a18c7fe009d725f085c10e83'
  says: the airdrop authority is set at the block
  for:
  - what
- id: authcode
  code: '0x7582fe6f0035b4f2a18c7fe009d725f085c10e83'
  is: empty
  says: the airdrop authority has no code at the block
  for:
  - notes
- id: authnonce
  nonce: '0x7582fe6f0035b4f2a18c7fe009d725f085c10e83'
  is: 0
  says: the airdrop authority has sent no transaction; presumed a live signing key
  for:
  - notes
- id: reveal
  call: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  fn: revealBlockNumber()(uint256)
  is: 13712059
  says: the Noble reveal block has passed
  for:
  - what
- id: ultrasonic
  call: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  fn: ultraSonicForkBlockNumber()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the ultrasonic block that closes Noble mints is unset
  for:
  - what
- id: minter
  call: '0x971fe57134d1b1b3d8d62ccadff1d2cf67e2b8ce'
  fn: minter()(address)
  is: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  says: this address is the minter of the token it mints
  for:
  - what
- id: tokenname
  call: '0x971fe57134d1b1b3d8d62ccadff1d2cf67e2b8ce'
  fn: name()(string)
  is: LONDON Embers
  says: the minted token is LONDON Embers
  for:
  - notes
- id: no1271
  selector: '0x7d228cbabd427272365a6ce4372225074a7e04aa'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: no ERC-1271 path for a signer with code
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
- who: r-7d228cba, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): London burn minter''s Noble mints need an ECDSA signature
    from the stored airdropAuthority key (no code, nonce 0, presumed live); the owner, a 2-of-12 Safe, can setAirdropAuthority
    (call passes at the block). Noble path open, 1,559 minted. Holds /bin/bash, whose empty. The refuter agrees;
    no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "ae390ec7840ce256a49c4ba5768cfed764dec90a04e58154928a174b9b3165e5"
related: []
---

## What happens

This minter lets a caller mint Noble tokens only with an ECDSA signature of its address and rank by the stored airdrop authority key. The Noble mint is open at the block. If that key's account takes real code, its signatures stop counting and Noble mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAirdrop](https://etherscan.io/address/0x7d228cbabd427272365a6ce4372225074a7e04aa#code) recovers the signature with ecrecover and compares it with the stored airdropAuthority.
- The [owner](https://etherscan.io/address/0x5766ab511a204c34661e85af5ba498e2e715a420), a 2-of-12 Safe, can replace that key with setAirdropAuthority.

## Reviewer notes

### Mechanism

mintNobleType (LondonBurnNoble, line 53) requires verifyAirdrop(msg.sender, nobility, signature). verifyAirdrop (lines 40-46) hashes the caller and rank, splits the 65-byte signature and calls isSigned(airdropAuthority, ...), which compares ecrecover of the raw hash, then of the eth_sign-prefixed hash, with airdropAuthority (Signature, lines 20-28). airdropAuthority is a storage variable set by setAirdropAuthority (lines 36-38, onlyOwner). At the block it is 0x7582fe6f0035b4f2a18c7fe009d725f085c10e83, an account with no code and nonce 0; the owner is a Safe 1.3.0 with threshold 2 of 12 owners, and an eth_call of setAirdropAuthority from it returns without revert while a call from another address reverts with the Ownable message. revealBlockNumber is 13,712,059 (passed) and ultraSonicForkBlockNumber is unset (max uint256), so the Noble path is open. This contract is the minter of the LONDON Embers token, which mints for it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: the Signature helper has only ecrecover, and the isValidSignature selector is absent from the runtime code.
- Ruled out: a rated signature-rechecked finding: airdrop recipients give nothing for their signature, and the owner can already void outstanding signatures by setting a new authority without migrating.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in, which forwards all gas.
- Ruled out: a closed path: the reveal block has passed, the ultrasonic block is unset, and this address is still the token's minter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
