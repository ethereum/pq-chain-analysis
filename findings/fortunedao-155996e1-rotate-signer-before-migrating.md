---
id: fortunedao-155996e1-rotate-signer-before-migrating
format: 2
title: FortuneDao allowlist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  name: FortuneDao
  code: verified
  code_url: https://etherscan.io/address/0x155996e1ccc0ad088519dd70f29feba04fdab7d4#code
  copies: 2
  family: f62d4067c98831a0f0aac7e5201c3443
  upgradeable: 'no'
  admin: '0xc28c639e76ebd3d93be67a5f5f07a6a5ce779bbc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before its account takes real code or the allowlist sale opens.
evidence_level: executed
checks:
- id: entry
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: function whitelistMint(uint256 amount, bytes calldata signature)
  says: whitelistMint is the allowlist mint
  line: 1768
  for:
  - evidence-1
  - what
- id: phase
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: require(status == Status.WhitelistSale, "WhitelistSale is not active.");
  says: whitelistMint runs only while the status is WhitelistSale
  line: 1772
  for:
  - what
- id: gate
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: _verify(_hash(amount, msg.sender), signature),
  says: the caller's amount and address must carry a valid signature
  line: 1775
  for:
  - evidence-1
  - what
- id: compare
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: return (_recover(hash, signature) == _signer);
  says: the recovered address must equal the stored _signer
  line: 1733
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: return hash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA
  line: 1741
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  line: 828
  for:
  - evidence-1
  - what
- id: zero
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature
  lines:
  - 829
  - 830
  for:
  - what
- id: throw
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: _throwError(error);
  says: recover raises the error
  lines:
  - 752
  - 753
  for:
  - what
- id: revert
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts
  line: 668
  for:
  - what
- id: decl
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: address private _signer;
  says: the signer is one stored address
  line: 1679
  for:
  - what
- id: signer
  storage: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000d'
  is: '0x000000000000000000000000a6d9e1682dca1080463caea9470d775ec208b6dc'
  says: the stored signer key at the block (slot 13, shown by the simulations)
  for:
  - what
- id: signercode
  code: '0xa6d9e1682dca1080463caea9470d775ec208b6dc'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xa6d9e1682dca1080463caea9470d775ec208b6dc'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: sim-other
  call: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  data: '0x9e852f7500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004111a6337c78e91ddb86c7e89525cfb3516142111228b000f7bacc177646996fb1108082c519307a458cdb12b0e2d0e4b4324e255f5ec3c56ff8034ec1d38c1e7c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x37d22fb7ca87151b2f6986ff841e2afcb5b0fad6'
  override:
    '0x155996e1ccc0ad088519dd70f29feba04fdab7d4':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature.
  says: with the sale opened and price 0, a pass signed by a key other than the stored signer is refused
  for:
  - what
- id: sim-ok
  call: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  data: '0x9e852f7500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004111a6337c78e91ddb86c7e89525cfb3516142111228b000f7bacc177646996fb1108082c519307a458cdb12b0e2d0e4b4324e255f5ec3c56ff8034ec1d38c1e7c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x37d22fb7ca87151b2f6986ff841e2afcb5b0fad6'
  override:
    '0x155996e1ccc0ad088519dd70f29feba04fdab7d4':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000037d22fb7ca87151b2f6986ff841e2afcb5b0fad6'
  is: 0x
  says: the same pass mints once slot 13, the signer, holds the signing key's address
  for:
  - what
- id: setter
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: _signer = signer;
  says: setSigner, onlyOwner, replaces the signer
  lines:
  - 1843
  - 1844
  for:
  - action
  - evidence-1
  - justification
- id: onlyowner
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions need the owner
  line: 1626
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setstatus
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: status = _status;
  says: setStatus, onlyOwner, sets the sale phase
  lines:
  - 1838
  - 1839
  for:
  - what
- id: owner
  call: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  fn: owner()(address)
  is: '0xc28c639e76ebd3d93be67a5f5f07a6a5ce779bbc'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0xc28c639e76ebd3d93be67a5f5f07a6a5ce779bbc'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xc28c639e76ebd3d93be67a5f5f07a6a5ce779bbc'
  is: 6
  says: the owner is an account that has sent 6 transactions
  for:
  - action
  - justification
  - what
- id: status
  call: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  fn: status()(uint8)
  is: '0'
  says: the status is Paused at the block
  for:
  - what
- id: paused
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: Paused,
  says: status 0 is Paused, 1 WhitelistSale
  lines:
  - 1669
  - 1673
  for:
  - what
- id: supply
  call: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is minted
  for:
  - what
- id: name
  call: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  fn: name()(string)
  is: FortuneDao
  says: the collection's name at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: public
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: require(status == Status.PublicSale, "Public sale is not active.");
  says: the unsigned mint is a separate public-sale phase
  line: 1797
  for:
  - notes
- id: reserve
  source: '0x155996e1ccc0ad088519dd70f29feba04fdab7d4'
  file: FortuneDao.sol
  has: function reserve(address recipient, uint256 amount) external onlyOwner {
  says: the owner's free reserve mint is a separate act
  line: 1752
  for:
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
- who: r-155996e1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FortuneDao 0x155996e1 (ERC721A, not upgradeable): whitelistMint recovers an eth-signed pass with
    OpenZeppelin ECDSA (ecrecover; a zero result reverts ''ECDSA: invalid signature'') and requires it to equal
    the private _signer (slot 13, 0xa6d9...b6dc, no code, nonce 0). It has no ERC-1271 path. Two eth_call simulations
    at block 26438999, with status set to WhitelistSale and price 0, show slot 13 is the signer: a test key''s pass
    reverts ''Invalid signature.'' and mints once slot 13 holds that key. setSigner (onlyOwner) replaces the key.
    The owner 0xc28c...9bbc has no code and nonce 6. The contract is dormant: status() is 0 (Paused), totalSupply
    is 0 and it holds 0 ETH. The owner can open the sale with setStatus. Rating INFORMATIONAL, rotate-signer-before-migrating.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks establish the signer-gated mint, paused but reopenable sale, and owner-controlled signer replacement; no duplicate or equivalent buyer path exists."
  claims: "42bd88e23ce870a79b40c19bc8b11fda4e7846643f3bf9a8daffbef0cbe3b8e7"
related: []
---

## What happens

This FortuneDao NFT collection lets an allowlisted buyer mint only with a pass signed by one stored signer key. The sale is paused and nothing is minted at this block; the owner can open it. If the signer's account takes real code, every pass fails; an EIP-7702 delegation keeps working.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x155996e1ccc0ad088519dd70f29feba04fdab7d4#code) mints only if ECDSA recovers the stored signer; the owner can replace it with setSigner.

## Reviewer notes

### Mechanism

whitelistMint (lines 1768-1794) requires status WhitelistSale (1772), then _verify(_hash(amount, msg.sender), signature) (1774-1777). _verify (1733) compares _recover with the private _signer (slot 13, 0xa6d9...b6dc, no code, nonce 0). _recover (1741) uses OpenZeppelin ECDSA recover on the eth-signed hash; tryRecover calls ecrecover (828) and turns a zero result into InvalidSignature (829-830), which recover raises (752-753) as 'ECDSA: invalid signature' (668). Under EIP-8151 a signer with real code recovers to zero, so every pass reverts. Two simulations at the block with status set to WhitelistSale and price 0: a pass from a test key reverts 'Invalid signature.'; with slot 13 set to that key it mints, which shows slot 13 is the signer. setSigner (1843-1845, onlyOwner) replaces the key; setStatus (1838-1841, onlyOwner) sets the phase. The owner 0xc28c...9bbc has no code and has sent 6 transactions. At the block status is 0 (Paused) and totalSupply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verify has none (line 1733), only ECDSA recovery.
- Ruled out: path closed for good: the status is Paused and nothing is minted, but the owner, an account with no code that has sent transactions, can call setStatus to open the allowlist sale, so the path is dormant.
- Ruled out: a direct path for the same act: mint() is a separate public-sale phase of one token per address without the allowlist (line 1797), and reserve() is the owner's free mint from its reserve (line 1752); neither is the allowlisted buyer's paid mint.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the row names one more address running this code, but the dossier lists no copies; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
