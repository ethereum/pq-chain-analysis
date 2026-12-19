---
id: automintererc721-f6b6d853-rotate-signer-before-migrating
format: 2
title: NFT collection refuses signed mints once its signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signing key's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6b6d85390a4254b437c4bcaff5eeaeb05e0bc7b'
  name: AutoMinterERC721
  code: verified
  code_url: https://etherscan.io/address/0x01153b3608d150ec4a18bcf127b37339acc717bd#code
  proxy_of: '0x01153b3608d150ec4a18bcf127b37339acc717bd'
  copies: 1
  upgradeable: 'no'
  admin: '0xee934b09229c02c3d9d8bedd5e34469cc64b73d3'
value:
  usd: 180
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Move ownership with transferOwnership before the owner's account takes real code; keep the whitelist signer's
  account free of real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x01153b3608d150ec4a18bcf127b37339acc717bd'
  file: contracts/AutoMinterERC721.sol
  line: 125
  has: address signer = ECDSA.recover(
  says: the signed mint recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x01153b3608d150ec4a18bcf127b37339acc717bd'
  file: contracts/AutoMinterERC721.sol
  line: 129
  has: require(signer == owner() || signer == whiteListSignerAddress, "The signature provided does not match");
  says: the recovered signer must be the owner or the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: match2
  source: '0x01153b3608d150ec4a18bcf127b37339acc717bd'
  file: contracts/AutoMinterERC721.sol
  line: 171
  has: require(signer == owner() || signer == whiteListSignerAddress, "The signature provided does not match");
  says: the batch signed mint checks the same two keys
  for:
  - evidence-1
- id: init
  source: '0x01153b3608d150ec4a18bcf127b37339acc717bd'
  file: contracts/AutoMinterERC721.sol
  line: 60
  has: whiteListSignerAddress = whiteListSignerAddress_;
  says: the whitelist signer is stored at setup
  for:
  - action
  - what
- id: wl
  storage: '0xf6b6d85390a4254b437c4bcaff5eeaeb05e0bc7b'
  slot: '0xd0'
  is: '0xcb0313b4cf58324b9a179bae8625af9cd7eb3df5'
  says: the stored whitelist signer at the block
  for:
  - action
  - what
- id: rotate
  source: '0x01153b3608d150ec4a18bcf127b37339acc717bd'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 68
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf6b6d85390a4254b437c4bcaff5eeaeb05e0bc7b'
  fn: owner()(address)
  is: '0xee934b09229c02c3d9d8bedd5e34469cc64b73d3'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xee934b09229c02c3d9d8bedd5e34469cc64b73d3'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xee934b09229c02c3d9d8bedd5e34469cc64b73d3'
  is: 7
  says: the owner has sent transactions
  for:
  - evidence-2
- id: remaining
  call: '0xf6b6d85390a4254b437c4bcaff5eeaeb05e0bc7b'
  fn: remaining()(uint256)
  is: 996
  says: 996 tokens are left to mint
  for:
  - what
- id: withdraw
  source: '0x01153b3608d150ec4a18bcf127b37339acc717bd'
  file: contracts/AutoMinterERC721.sol
  line: 326
  has: function transferBalance(address payable to, uint256 ammount) onlyOwner() public{
  says: only the owner withdraws the ETH the collection holds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf6b6d85390a4254b437c4bcaff5eeaeb05e0bc7b'
  is: 100000000000000000
  says: the collection holds 0.1 ETH of mint fees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f6b6d853, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Frida Klub (AutoMinterERC721 clone of 0x01153b36, verified): signed mints accept only the owner or
    the whitelist signer set at initialize, ECDSA, no ERC-1271; the whitelist signer can never be replaced, owner
    signatures still work. Open (996 left). The owner (no code, 7 txs) withdraws the 0.1 ETH directly; public random
    mints need no signature. PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Frida Klub (AutoMinterERC721 clone of 0x01153b36, verified): signed mints accept only the owner or the whitelist signer set at initialize, ECDSA, no ERC-1271; the whitelist signer can never be repl..."
  claims: "c80d91679785cc99155c7f6149154ec5a6838cae3d87fa8107b8600d09ee323c"
related: []
---

## What happens

This NFT collection mints to anyone who brings a signature from its owner or from a whitelist signer stored at setup; 996 tokens remain. If a signing key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x01153b3608d150ec4a18bcf127b37339acc717bd#code) recovers the signer with ECDSA and accepts only the owner or the stored whitelist signer.
- The [owner](https://etherscan.io/address/0xee934b09229c02c3d9d8bedd5e34469cc64b73d3) is an account without code and can hand ownership to a new key with transferOwnership.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of AutoMinterERC721 with its own state. Both mintWithSignature functions (lines 120-155 and 159-200) hash the mint terms, recover the signer with OpenZeppelin ECDSA.recover (lines 125-127, 167-169) and require it to equal owner() or whiteListSignerAddress (lines 129, 171). The whitelist signer is written only in initialize (line 60); no other function in the source writes it. The owner is replaceable by transferOwnership (OwnableUpgradeable line 68), callable by the current owner, an account without code with nonce 7 at the block. Guards on the signed path at the block: no enable flag (mintSelectionEnabled and mintRandomEnabled gate only the public mints); a per-account limit (mintLimit 10, set by the owner with changeMintLimit, or a limit inside the signed terms); remaining() is 996, so tokens are left. The path is open. Under EIP-8151 a signer whose account has real code recovers nothing and ECDSA.recover reverts, so that key's mints stop. The ETH held is mint fees, which only the owner withdraws by a direct call (transferBalance, lines 326-338), with 5% to the constant shareAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the signed mints call ECDSA.recover only (lines 125-129, 167-171).
- Ruled out: a direct path for the same act: the owner can mint free tokens directly with mintToAccount (line 203) and airDropRandomToAccounts (line 210), but a buyer's paid mint at a signer-chosen fee and limit needs a signature; the whitelist signer has no direct path.
- Ruled out: key state: the stored whitelist signer 0xcb0313b4cf58324b9a179bae8625af9cd7eb3df5 has no code and nonce 0 at the block (presumed live); the owner has no code.
- Ruled out: a key the whitelist signer can rotate: no function writes whiteListSignerAddress after initialize and the clone cannot be upgraded; owner signatures remain accepted beside it.
- Ruled out: unused clone: the address is initialized (slot 0 is 1), has an owner, holds 0.1 ETH and has paid out 0.1 ETH (ammountWithdrawn).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
