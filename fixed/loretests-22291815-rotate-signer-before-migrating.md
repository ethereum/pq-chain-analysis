---
id: loretests-22291815-rotate-signer-before-migrating
format: 2
title: Whitelist presale mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22291815737012f23b986e112c31bb2d0ce22615'
  name: Loretests
  code: verified
  code_url: https://etherscan.io/address/0x22291815737012f23b986e112c31bb2d0ce22615#code
  copies: 1
  upgradeable: 'no'
  admin: '0x86f39145135f282afd9444ee2f82f6eb6079d0d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: mint1
  source: '0x22291815737012f23b986e112c31bb2d0ce22615'
  file: contracts/Loretests.sol
  lines:
  - 228
  - 230
  has: require(_isValidSignature(msg.sender, _signature) == true, "Not whitelisted");
  says: mint1, the presale mint, requires a whitelist signature for the caller
  for:
  - evidence-1
  - what
- id: whitelist
  source: '0x22291815737012f23b986e112c31bb2d0ce22615'
  file: contracts/Loretests.sol
  line: 592
  has: bytes32 hash = keccak256(abi.encodePacked("whitelist", user));
  says: the signed message is built from the word whitelist and the caller's address
  for:
  - what
- id: recover
  source: '0x22291815737012f23b986e112c31bb2d0ce22615'
  file: contracts/Loretests.sol
  line: 593
  has: address signer_ = hash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA over the Ethereum signed message hash
  for:
  - evidence-1
  - what
- id: verify
  source: '0x22291815737012f23b986e112c31bb2d0ce22615'
  file: contracts/Loretests.sol
  lines:
  - 591
  - 595
  has: return signer_ == signer;
  says: the recovered address is compared with the signer kept in storage
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x22291815737012f23b986e112c31bb2d0ce22615'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which reads the recovered account's code under the change
  for:
  - justification
  - what
- id: revert
  source: '0x22291815737012f23b986e112c31bb2d0ce22615'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 106
  has: _throwError(error);
  says: a recovery that yields no address reverts the call instead of returning false
  for:
  - what
- id: setter
  source: '0x22291815737012f23b986e112c31bb2d0ce22615'
  file: contracts/Loretests.sol
  lines:
  - 435
  - 438
  has: function setSigner(address signer_) public onlyOwner {
  says: setSigner replaces the signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x22291815737012f23b986e112c31bb2d0ce22615'
  file: contracts/Loretests.sol
  line: 96
  has: signer = msg.sender;
  says: the constructor sets the signer to the deployer
  for:
  - notes
- id: signer
  call: '0x22291815737012f23b986e112c31bb2d0ce22615'
  fn: getSigner()(address)
  is: '0x86f39145135f282afd9444ee2f82f6eb6079d0d5'
  says: the signer kept in storage at the block
  for:
  - evidence-2
- id: owner
  call: '0x22291815737012f23b986e112c31bb2d0ce22615'
  fn: owner()(address)
  is: '0x86f39145135f282afd9444ee2f82f6eb6079d0d5'
  says: the owner that can call setSigner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x86f39145135f282afd9444ee2f82f6eb6079d0d5'
  is: empty
  says: the signer's account holds no code, so it is an ECDSA key today
  for:
  - evidence-3
  - justification
- id: signer-nonce
  nonce: '0x86f39145135f282afd9444ee2f82f6eb6079d0d5'
  is: 26
  says: the signer's account has sent 26 transactions, so the key is live
  for:
  - evidence-3
- id: presale
  call: '0x22291815737012f23b986e112c31bb2d0ce22615'
  fn: presaleActive()(bool)
  is: true
  says: the presale is on at the block
  for:
  - what
- id: paused
  call: '0x22291815737012f23b986e112c31bb2d0ce22615'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: public-sale
  call: '0x22291815737012f23b986e112c31bb2d0ce22615'
  fn: publicSaleActive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - what
- id: supply
  call: '0x22291815737012f23b986e112c31bb2d0ce22615'
  fn: totalSupply()(uint256)
  is: 4
  says: four tokens are minted at the block
  for:
  - what
- id: max-supply
  call: '0x22291815737012f23b986e112c31bb2d0ce22615'
  fn: maxSupply()(uint256)
  is: 50
  says: the collection is capped at 50 tokens
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22291815737012f23b986e112c31bb2d0ce22615'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x22291815737012f23b986e112c31bb2d0ce22615'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, so a signer with real code is not asked another
    way
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x22291815737012f23b986e112c31bb2d0ce22615'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature(bytes,bytes) selector either
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the text of the change at the study's pinned commit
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
- who: r-22291815, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Loretests accepts a presale mint only on a whitelist signature recovered with ecrecover and compared
    with the stored signer, and setSigner replaces that key. The study filed the row LOW; a notice that breaks only
    when the signer moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every
    part, showing with a stubbed signer slot that mint1 accepts the stored key''s signature and refuses another.
    The fix is to set a new signer before that account takes real code. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: mint1 recovers the whitelist signature with ECDSA and compares it with the stored signer, setSigner is owner-only, and every check re-ran at the block."
  claims: "466dd97dff507b956adbb8329d50b28cdb8589f1a43d1cc26a35f8e01e7b24fc"
related: []
---

## What happens

This NFT sale mints in presale against a whitelist signature from one stored signer key. If that key's account takes real code, presale mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working. The presale is open and the public sale closed, with 4 of 50 tokens minted.

## Evidence

- [mint1](https://etherscan.io/address/0x22291815737012f23b986e112c31bb2d0ce22615#code) recovers the whitelist signature with ECDSA and accepts it only if the recovered address is the stored signer.
- [setSigner](https://etherscan.io/address/0x22291815737012f23b986e112c31bb2d0ce22615#code) replaces the signer, and only the owner can call it; at the block the owner and the signer are one account.
- The [signer's account](https://etherscan.io/address/0x86f39145135f282afd9444ee2f82f6eb6079d0d5) has no code and has sent 26 transactions; the contract holds no ETH at the block.

## Reviewer notes

### Mechanism

mint1 (Loretests.sol, lines 228-237) is the presale mint: it requires presaleActive and _isValidSignature(msg.sender, _signature) (line 230). _isValidSignature (lines 591-595) hashes keccak256(abi.encodePacked("whitelist", user)), applies toEthSignedMessageHash and recovers with ECDSA.recover; it returns true only when the recovered address equals the signer kept in storage (line 594). ECDSA.recover calls ecrecover (ECDSA.sol line 171) and reverts with "ECDSA: invalid signature" when the recovery yields address(0) (ECDSA.sol lines 104-107, 27). Under EIP-8151 a recovery whose result holds real code returns nothing, so no signature can make the comparison true, so mint1 reverts for every caller that reaches the check until a new signer is set. signer is written by the constructor to the deployer (line 96) and by setSigner (lines 435-438, onlyOwner). At block 26,438,999 the signer and the owner are both 0x86f39145135f282afd9444ee2f82f6eb6079d0d5, an account with no code that has sent 26 transactions; presaleActive is true, publicSaleActive false, paused false, totalSupply 4 of maxSupply 50, and the contract holds no ETH. There is no ERC-1271 path: _isValidSignature is the only signature check in the source and the runtime code holds no isValidSignature selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: _isValidSignature is the only signature check in the source, and neither isValidSignature selector is in the runtime code.
- Ruled out: the signer key being unset or already a contract: getSigner() is 0x86f39145135f282afd9444ee2f82f6eb6079d0d5 at the block and that account has no code.
- Ruled out: the signed path being closed for good: presaleActive is true and paused is false at the block, totalSupply is 4 of maxSupply 50, and only the owner can change the presale flag or the pause.
- Ruled out: a mint without a signature in presale: mintPublic needs publicSaleActive, which is false at the block, and mintReserve is onlyOwner, so a buyer has no other presale mint.
- Ruled out: another party already holding the signature (a rated finding instead of a notice): the whitelist signature is checked in the same call that mints, so nothing is re-checked later on chain.
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas to the precompile, so nothing fails under the change with nobody migrating, and the dossier holds no replay of this address.
- Ruled out: this address being implementation code behind proxies or clones: the tool read no proxy slots and this address holds its own state (owner, presale flag, 4 tokens minted).
- Ruled out: a copy of the code in use elsewhere: the dossier lists no other address running this code, so the card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
