---
id: erc721soulboundtokenimpl-012e69db-fixed-signer
format: 2
title: Minting stops for new collectors if the signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops if the signing account takes real code; no function or upgrade replaces that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  name: ERC721SoulboundTokenImpl
  code: verified
  code_url: https://etherscan.io/address/0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1#code
  proxy_of: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signing account free of real code while minting is open, or first deploy a new token with a new
  signing key.
evidence_level: source
checks:
- id: clone
  bytecode: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  has: '0x363d3d373d3d3d363d73e3caa56dc6aae22f4d89200c4e74418dc45d8db15af43d82803e903d91602b57fd5bf3'
  says: the whole code is a minimal clone with its implementation address fixed inside
  for:
  - admin
  - evidence-2
  - justification
- id: impl-no-upgrade
  selector: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for:
  - admin
  - justification
- id: impl-no-upgrade-call
  selector: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall
  for:
  - admin
  - justification
- id: no-transfer-owner
  selector: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  fn: transferOwnership(address)
  absent: true
  says: the implementation has no transferOwnership
  for:
  - admin
- id: no-setter
  selector: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  fn: setTrustedAddress(address)
  absent: true
  says: the implementation has no setTrustedAddress
  for:
  - admin
  - justification
- id: no-1271
  selector: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never names the ERC-1271 check
  for:
  - notes
- id: owner-src
  source: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  file: contracts/tokens/erc721/clones/ERC721SoulboundTokenImpl.sol
  line: 125
  has: owner = _owner;
  says: initialize stores the owner; no other line of the contract uses it
  for:
  - admin
- id: key-set
  source: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  file: contracts/tokens/erc721/clones/ERC721SoulboundTokenImpl.sol
  line: 126
  has: trustedAddress = _trustedAddress;
  says: initialize stores the signing key, the one line that writes it
  for:
  - action
  - justification
  - what
- id: init-once
  source: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  file: contracts/tokens/erc721/clones/ERC721SoulboundTokenImpl.sol
  lines:
  - 100
  - 108
  has: ) public initializer {
  says: initialize carries the run-once guard
  for:
  - what
- id: id-start
  source: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  file: contracts/tokens/erc721/clones/ERC721SoulboundTokenImpl.sol
  line: 120
  has: nextTokenId = 1;
  says: token ids start at 1
  for:
  - evidence-3
- id: init-slot
  storage: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the clone's initialized version is 1
  for:
  - evidence-2
- id: init-closed
  call: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  fn: initialize(string,string,string,string,address,address,uint256)
  args:
  - a
  - b
  - c
  - d
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  reverts_with: 'Initializable: contract is already initialized'
  says: a second initialization reverts
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: claimed
  source: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  file: contracts/tokens/erc721/clones/ERC721SoulboundTokenImpl.sol
  line: 133
  has: if (claims[msg.sender] != 0) {
  says: an account that already minted is refused
  for:
  - what
- id: digest
  source: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  file: contracts/tokens/erc721/clones/ERC721SoulboundTokenImpl.sol
  line: 152
  has: keccak256(abi.encode(_MINT_TYPEHASH, msg.sender))
  says: the signed message names the caller
  for:
  - evidence-1
  - what
- id: compare
  source: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  file: contracts/tokens/erc721/clones/ERC721SoulboundTokenImpl.sol
  lines:
  - 154
  - 160
  has: if (ECDSAUpgradeable.recover(digest, v, r, s) != trustedAddress) {
  says: mint reverts unless the recovered signer is the stored key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-to
  source: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  file: contracts/tokens/erc721/clones/ERC721SoulboundTokenImpl.sol
  line: 162
  has: _mintToken(msg.sender, tokenId);
  says: the token goes to the account that sends the call
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 152
  - 155
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an error, on which recover reverts
  for:
  - what
- id: key
  storage: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  slot: '0x70'
  is: '0x0000000000000000000000003459793a4f7e0879054cb1c7fe53e896a9afe264'
  says: the slot of trustedAddress holds the signing account
  for:
  - action
  - evidence-3
- id: key-code
  code: '0x3459793a4f7e0879054cb1c7fe53e896a9afe264'
  is: empty
  says: the signing account has no code
  for:
  - action
  - evidence-3
- id: next-id
  call: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  fn: nextTokenId()(uint256)
  is: '19'
  says: the next token id is 19, so 18 tokens are minted
  for:
  - evidence-3
- id: last-owner
  call: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  fn: ownerOf(uint256)(address)
  args:
  - 18
  is: '0x45a4c9f942e646ac5796194ef0c95f979cccbe34'
  says: token 18 has an owner
  for:
  - notes
- id: supply
  call: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  fn: maxSupply()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the supply cap is the largest 256-bit number
  for:
  - action
  - evidence-3
- id: fee
  call: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  fn: MINT_FEE()(uint256)
  is: '500000000000000'
  says: a mint costs 0.0005 ETH
  for:
  - notes
- id: owner
  call: '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  fn: owner()(address)
  is: '0xf6cc559597c3e91c0f56924a23945da74c3d1e40'
  says: owner() names an account that no function gives any power
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x012e69dbadf8e6b62d43403e165aeb77a2a92f54'
  is: '0'
  says: the contract holds 0 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches; a delegation
    still recovers
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-012e69db, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: a soulbound token clone (EIP-1167, initialized, nobody can upgrade it) that mints only on signatures
    of a key initialize set once; minters send the call, so unfixed third-party (the owner''s ruling of 2026-12-19).
    PQ-17 INFORMATIONAL, liveness. The path is live. The refuter agrees; no corrections.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: a soulbound token clone (EIP-1167, initialized, nobody can upgrade it) that mints only on signatures of a key initialize set once; minters send t"
  claims: "76863250af63738bebbdf7762291acd978aa421740788291252c7fa517143161"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok. The ten source checks now read the implementation the clone delegates to, verified on Sourcify; the clone check ties the two."
  claims: "1293271eb49660b795a8175736d622fa8c06e381bde57683a103c75fafd9e75a"
related: []
---

## What happens

Each account can mint one soulbound token with a signature from a key set once at initialization. If that key's account takes real code, minting reverts; an EIP-7702 delegation keeps working. The minters lose out: they send the call but cannot make the key's account vouch.

## Evidence

- [mint](https://etherscan.io/address/0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1#code) recovers the signer of a message naming the caller and reverts unless it is the stored key.
- [The contract](https://etherscan.io/address/0x012e69dbadf8e6b62d43403e165aeb77a2a92f54#code) is a minimal clone with a fixed implementation; it is initialized and refuses a second initialization.
- [The signing account](https://etherscan.io/address/0x3459793a4f7e0879054cb1c7fe53e896a9afe264) has no code; 18 tokens are minted and the supply cap is the largest possible number.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of 0xe3caa56dc6aae22f4d89200c4e74418dc45d8db1, whose address is fixed in the clone's code. initialize (lines 100-128) writes trustedAddress (slot 112) once; slot 0 reads 1, so it cannot run again. mint(r, s, v) (lines 132-165) checks in order: the caller has no earlier claim; msg.value equals MINT_FEE (0.0005 ETH); the signer recovered from the EIP-712 message Mint(msg.sender) equals trustedAddress; the token id does not exceed maxSupply (2^256-1). It then records the token and forwards the fee to MINT_FEE_RECIPIENT. With real code at trustedAddress and no vouch, ecrecover returns nothing, the ECDSA library reverts, and nothing is minted. The minter sends the call and cannot run the key account's code to vouch. The path is live: there is no pause, no window and no reachable cap. owner() returns 0xf6cc559597c3e91c0f56924a23945da74c3d1e40, but the source reads owner nowhere except through its getter: the owner can neither upgrade, replace the key nor mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An uninitialized or unused address: slot 0 reads 1, nextTokenId is 19 and token 18 has an owner.
- Ruled out: An upgrade: the clone has its target in its code, and the target has no upgradeTo or upgradeToAndCall.
- Ruled out: A key setter: trustedAddress is written at line 126 only, inside initialize, which reverts at the block.
- Ruled out: An ERC-1271 path for a signer with real code: mint compares the recovered address directly (line 154), and the target lacks isValidSignature.
- Ruled out: A mint without a signature: _mintToken is called only at line 162, after the signature check.
- Ruled out: A closed path: a read-only mint with the 0.0005 ETH fee, a test signature and slot 112 overridden to the test key succeeds at the block; the same call without the override reverts with InvalidAddress.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: Funds locked: mint forwards the whole fee in the same call, and the contract holds 0 ETH at the block. Other tokens it may hold were not listed.
- Ruled out: Other clones of the same implementation: the dossier lists none, which does not show there are none. This card is about this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: the source checks read the implementation, whose verified source is on Sourcify; no claim changed.
