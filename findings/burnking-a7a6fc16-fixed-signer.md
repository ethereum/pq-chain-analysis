---
id: burnking-a7a6fc16-fixed-signer
format: 2
title: Burn King's burns and mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer account takes real code; users who submit its signatures lose the
  burn and mint.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  name: BurnKing
  code: verified
  code_url: https://etherscan.io/address/0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd23e4e64c025b3299772fc735631e0feb2b9cf0e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new contract with a replaceable signer, before that
  key migrates.
evidence_level: source
checks:
- id: pubkey-var
  source: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  file: contracts/BurnKing.sol
  line: 31
  has: address public publicKey;
  says: the signer key is the publicKey storage variable
  for:
  - evidence-1
  - what
- id: ctor-set
  source: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  file: contracts/BurnKing.sol
  line: 65
  has: publicKey = _publicKey;
  says: the constructor sets the signer key once
  for:
  - action
  - evidence-1
  - what
- id: compare
  source: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  file: contracts/BurnKing.sol
  lines:
  - 147
  - 150
  has: require(verifyMessage(_concatenatedParams, v, r, s) == publicKey, 'Your signature is not valid');
  says: the recovered address must equal publicKey or the call reverts
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  file: contracts/BurnKing.sol
  line: 173
  has: address signer = ecrecover(prefixedHashMessage, _v, _r, _s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: burn-eth
  source: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  file: contracts/BurnKing.sol
  lines:
  - 82
  - 89
  has: checkParamsVerification(_signature, concatenatedParams);
  says: 'burnEther is external and payable: the caller submits the signature and burns ether'
  for:
  - justification
  - what
  - whose
- id: burn-erc20
  source: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  file: contracts/BurnKing.sol
  lines:
  - 100
  - 106
  has: checkParamsVerification(_signature, concatenatedParams);
  says: 'burnERC20 is external: the caller submits the signature and burns tokens'
  for:
  - justification
  - what
  - whose
- id: mint-to-caller
  source: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  file: contracts/BurnKing.sol
  lines:
  - 75
  - 79
  has: mintFor(_poolType, msg.sender);
  says: a passing burn mints the NFT to the caller
  for:
  - what
  - whose
- id: pubkey
  call: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: publicKey()(address)
  is: '0xce26ce7b50c23268e7a45988c70086a86dda1f37'
  says: publicKey is 0xce26…1f37 at the block
  for:
  - justification
  - what
- id: pubkey-slot
  storage: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  slot: '0xc'
  is: '0x000000000000000000000000ce26ce7b50c23268e7a45988c70086a86dda1f37'
  says: storage slot 12 holds publicKey 0xce26…1f37
  for:
  - notes
- id: signer-code
  code: '0xce26ce7b50c23268e7a45988c70086a86dda1f37'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the signer account holds an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xce26ce7b50c23268e7a45988c70086a86dda1f37'
  is: 5
  says: the signer account has sent 5 transactions
  for:
  - evidence-3
- id: total-supply
  call: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens are minted at the block
  for:
  - evidence-2
- id: pool0-limit
  call: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: poolTypeToLimit(uint8)(uint256)
  args:
  - 0
  is: 4000
  says: the Common pool limit is 4000
  for:
  - evidence-2
- id: pool0-count
  call: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: _nftTypesCount(uint8)(uint256)
  args:
  - 0
  is: 1
  says: one Common token is minted
  for:
  - evidence-2
- id: pool1-limit
  call: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: poolTypeToLimit(uint8)(uint256)
  args:
  - 1
  is: 2000
  says: the UnCommon pool limit is 2000
  for:
  - evidence-2
- id: pool1-count
  call: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: _nftTypesCount(uint8)(uint256)
  args:
  - 1
  is: 1
  says: one UnCommon token is minted
  for:
  - evidence-2
- id: no-set-pubkey
  selector: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: setPublicKey(address)
  absent: true
  says: no setPublicKey function is in the runtime code
  for:
  - action
  - evidence-2
- id: no-upgrade
  selector: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function is in the runtime code
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - notes
- id: bad-sig
  call: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: checkParamsVerification(bytes,string)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - ''
  reverts_with: Your signature is not valid
  says: a signature that recovers to no key is refused today
  for:
  - notes
- id: burn-eth-sel
  selector: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: burnEther(bytes,uint256,uint256,uint256,uint8)
  says: the runtime code has burnEther
  for:
  - notes
- id: burn-erc20-sel
  selector: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: burnERC20(bytes,uint256,uint256,uint256,uint8,address)
  says: the runtime code has burnERC20
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner
  call: '0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45'
  fn: owner()(address)
  is: '0xd23e4e64c025b3299772fc735631e0feb2b9cf0e'
  says: owner() is 0xd23e…cf0e at the block
  for:
  - notes
- id: owner-code
  code: '0xd23e4e64c025b3299772fc735631e0feb2b9cf0e'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xd23e4e64c025b3299772fc735631e0feb2b9cf0e'
  is: 60
  says: the owner account has sent 60 transactions
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7a6fc16, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BurnKing (verified, not a proxy): burnEther and burnERC20 call checkParamsVerification, which compares
    ecrecover(verifyMessage(...)) with publicKey set only in the constructor (slot 12, no setter or upgrade). PQ-17
    fixed-signer, INFORMATIONAL, liveness, unfixed: third-party, whose users: the user sends the call and never
    calls the signer, so the signer cannot vouch. The signer account holds an EIP-7702 delegation (still recovers),
    nonce 5; pools are open (totalSupply 2). Refuter agreed with no objection; no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: the burn calls need the fixed constructor signer's ECDSA signature; users send the call and cannot make the signer vouch."
  claims: "4baa76a363210139608834223b3be392fdc1641bb0e76abe2102bb13fd79e102"
related: []
---

## What happens

Burn King mints an NFT when a caller burns ether or tokens with a signature that recovers to the key set at deployment. If that signer takes real code, recovery returns nothing and burn calls revert: users submit the signature and cannot make the signer vouch. An EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45#code) sets the signer key once in its constructor and requires each burn signature to recover to it with ecrecover.
- [At the block](https://etherscan.io/address/0xa7a6fc16e7c49b1ce28e72ea6b60c506de3bae45#readContract) the contract has no setPublicKey or upgrade function, two tokens are minted, and the pools have room.
- [The signer account](https://etherscan.io/address/0xce26cE7b50c23268e7a45988c70086a86ddA1f37) holds an EIP-7702 delegation at the block, which keeps working, and has sent 5 transactions.

## Reviewer notes

### Mechanism

BurnKing is a verified ERC-721 contract, not a proxy. publicKey is stored at slot 12 (line 31) and written only in the constructor (line 65) to 0xce26cE7b50c23268e7a45988c70086a86ddA1f37; no other assignment and no setter or upgrade. burnEther (lines 82-98, external payable) and burnERC20 (lines 100-119, external) take a 65-byte signature and call checkParamsVerification (lines 147-150), which recovers the signer with ecrecover over the EIP-191 hash of the parameters (verifyMessage, lines 169-175) and requires it to equal publicKey (line 149). On a match, burnEther sends _tokenCount wei to address(0) and burnERC20 burns _tokenCount tokens from msg.sender, then mints an NFT to msg.sender (lines 75-79, 121-135). Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so line 149 fails and both burns revert. The user sends the call and submits the signature; the signer's code never runs in it, so the vouch cannot help: third-party. At the block the publicKey account holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786 and nonce 5; totalSupply is 2 (1 of 4,000 Common, 1 of 2,000 UnCommon); the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the verified source calls ecrecover directly and the runtime code has no isValidSignature selector.
- Ruled out: a way to replace the key: publicKey is set only in the constructor (line 65); no setPublicKey selector and no upgradeTo exist.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all remaining gas; the only break is the empty recovery once the signer has real code.
- Ruled out: the signer already holding real code: its account holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786, which EIP-8151 still recovers.
- Ruled out: a closed path: totalSupply is 2, the Common pool has 1 of 4,000 and UnCommon 1 of 2,000, and the verified source has no pause function.
- Ruled out: the signer losing anything: the signer does not lose; users submit the signature and lose the burn and mint, so unfixed is third-party, not no-vouch. Both burns mint to msg.sender and never call the signer.
- Ruled out: a signature another party already acted on: the user submits it in the same call that burns and mints; nothing is paid before the check.
- Ruled out: a direct unsigned mint: mintFor is internal and only called from transferNftFromPool inside burnEther and burnERC20 after the signature check.
- Ruled out: copies and dependents: the dossier lists no other address running this code and none calling it, and no replay or traced recovery.
- Ruled out: other assets: the card states only the 0 ETH balance; other tokens were not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
