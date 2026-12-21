---
id: vfticket-c9b82bad-rotate-signer-before-migrating
format: 2
title: 'VFTicket: the signed self-service rental stops if its signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: the signer is unset, so setUser refuses every call; rotate any new signer before its account
  takes real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  name: VFTicket
  code: verified
  code_url: https://etherscan.io/address/0xc9b82badf090551a9c5ff6010bbdfb39587bd007#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 96
impact: liveness
action: Set a signer only on a key that stays an EOA or a delegation, and replace it with setSigner before its account
  takes real code.
evidence_level: source
checks:
- id: setuser
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: contracts/token/ERC4907VF.sol
  lines:
  - 41
  - 71
  has: if (!_isValidSignature(txHash, signature)) { revert ERC4907VFInvalidSignature(); }
  says: setUser refuses the call unless the signature is the stored signer's
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: contracts/token/ERC4907VF.sol
  lines:
  - 184
  - 191
  has: address signer = txHash.toEthSignedMessageHash().recover(signature); return signer == _signer;
  says: the signature is recovered with ecrecover and compared with the stored signer
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: a recovery that gives no address is an error, never the zero address
  for:
  - what
- id: ecdsa-throw
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: recover reverts instead of returning zero
  for:
  - what
- id: owner-gate
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: contracts/token/ERC4907VF.sol
  lines:
  - 66
  - 68
  has: if (!_isApprovedOrOwner(msg.sender, tokenId)) { revert ERC4907VFTransferCallerIsNotOwnerNorApproved(); }
  says: only the ticket's owner or an approved account may set a user
  for:
  - notes
- id: freshness
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: contracts/token/ERC4907VF.sol
  lines:
  - 62
  - 64
  has: if ((timestamp + 15 minutes) <= block.timestamp) { revert ERC4907VFTransactionExpired(); }
  says: the signed order must be less than 15 minutes old
  for:
  - notes
- id: minted
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: contracts/token/ERC4907VF.sol
  line: 143
  has: _requireMinted(tokenId);
  says: the ticket must be minted
  for:
  - notes
- id: setsigner
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: contracts/examples/VFTicket.sol
  lines:
  - 64
  - 70
  has: function setSigner(address signer) public override onlyRole(getAdminRole()) { super.setSigner(signer); }
  says: setSigner replaces the stored signer and only the access-control admin may call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: contracts/extensions/accesscontrol/AccessControlVFExtension.sol
  lines:
  - 16
  - 19
  has: modifier onlyRole(bytes32 role) virtual { _controlContract.checkRole(role, _msgSender()); _; }
  says: the role check is made by the control contract
  for:
  - evidence-1
- id: setuseradmin
  source: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  file: contracts/examples/VFTicket.sol
  lines:
  - 146
  - 152
  has: public onlyRoles(getMinterRoles()) { _setUser(tokenId, user, expires); }
  says: a minter sets the user without a signature
  for:
  - notes
- id: signer-unset
  storage: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  slot: '0x0b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the stored signer is zero at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-of-1
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xfBeC675E1e17d21Dc36BD827CCE7Df06C897FFDC'
  says: the caller used in the setUser checks owns ticket 1
  for:
  - evidence-2
- id: owner-refused
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: setUser(uint256,address,uint64,string,uint256,bytes)()
  args:
  - 1
  - '0x2222222222222222222222222222222222222222'
  - 1900000000
  - order-1
  - 1794969479
  - '0xcda8bb7493a597371820410f474925a75cae82be6e176eb3399ca18925cd36954c8351aa81a7d4516d05bed1a39c81ea0b381f27963b640710d29dc388b4ef1d1c'
  from: '0xfBeC675E1e17d21Dc36BD827CCE7Df06C897FFDC'
  reverts_with: '0x4a484b61'
  says: 'the ticket''s owner cannot set a user: a real key''s signature is refused'
  for:
  - evidence-2
  - justification
  - what
- id: override-ok
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: setUser(uint256,address,uint64,string,uint256,bytes)()
  args:
  - 1
  - '0x2222222222222222222222222222222222222222'
  - 1900000000
  - order-1
  - 1794969479
  - '0xcda8bb7493a597371820410f474925a75cae82be6e176eb3399ca18925cd36954c8351aa81a7d4516d05bed1a39c81ea0b381f27963b640710d29dc388b4ef1d1c'
  from: '0xfBeC675E1e17d21Dc36BD827CCE7Df06C897FFDC'
  is: 0x
  override:
    '0xc9b82badf090551a9c5ff6010bbdfb39587bd007':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000001e556eab5328a1b224c7927f46756d592441293c'
  says: with the signer slot holding that key the same call goes through, so only the unset signer blocks it
  for:
  - evidence-2
- id: control-code
  code: '0xcdf831868185c4e92433b2f66a88123523011ecf'
  is: contract
  bytes: 7663
  says: the access-control contract has code at the block
  for:
  - evidence-3
- id: admin-role
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: getAdminRole()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the role setSigner checks is the control contract's admin role
  for:
  - evidence-3
- id: has-admin
  call: '0xcdf831868185c4e92433b2f66a88123523011ecf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  is: true
  says: the token's deployer holds the admin role at the block
  for:
  - evidence-3
  - what
- id: admin-code
  code: '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  is: 4755
  says: the admin has sent 4,755 transactions, so it is live
  for:
  - evidence-3
- id: admin-sets
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: setSigner(address)()
  args:
  - '0x1E556EAb5328A1B224c7927F46756d592441293C'
  from: '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  is: 0x
  says: the admin can set a signer at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: not-admin
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: setSigner(address)()
  args:
  - '0x1E556EAb5328A1B224c7927F46756d592441293C'
  from: '0x1E556EAb5328A1B224c7927F46756d592441293C'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: any other account is refused by the role check
  for:
  - notes
- id: supply
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: totalSupply()(uint256)
  is: 10255
  says: 10,255 tickets exist
  for:
  - notes
- id: mint-active
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: isMintActive()(bool)
  is: true
  says: minting is active
  for:
  - notes
- id: mint-locked
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: mintingPermanentlyLocked()(bool)
  is: false
  says: minting is not permanently locked
  for:
  - notes
- id: held
  call: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  is: 0
  says: the contract holds none of its own tickets
  for:
  - notes
- id: no-signer-getter
  selector: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: signer()
  absent: true
  says: the code has no getter for the stored signer
  for:
  - notes
- id: no-1271
  selector: '0xc9b82badf090551a9c5ff6010bbdfb39587bd007'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9b82bad, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the card should say the signed self-service path stops, not that the rentals stop; setUserAdmin
    (VFTicket.sol lines 146-152) sets the same rental user with no signature, and the admin holds a minter role
    at the block and its call succeeds.; What happens: it should name that minter path (the author''s own setuseradmin
    check shows it), so a reader does not think the rental feature dies with the signer.'
- who: reader-67, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VFTicket''s setUser sets a ticket''s rental user only on a stored signer''s signature; the signer
    is unset at the block, and the access-control admin (a live deployer, nonce 4,755) can set one again with setSigner,
    so a new signer rotates before its account takes real code. Re-rated LOW to INFORMATIONAL (migration notice,
    PQ-17). The refuter objected that the title said rentals stop and that What happens omitted the minter''s unsigned
    setUserAdmin; I corrected the title and named that path, and the card now scopes the loss to the signed self-service
    path. Re-submitted and re-checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setUser needs the stored signer (slot 11, unset now) and setSigner by the live admin reopens it; a minter's setUserAdmin stays unsigned; no 1271; title now scopes the loss to the signed path"
  claims: "814e2d3a7061984bcd42d9106795ebbbd56dd286b1471fc923c6696909c9b07a"
related: []
---

## What happens

setUser sets a ticket's rental user only on a stored signer's signature; a minter can set one without it. The signer is unset at the block, so every signature is refused; the admin can set one again with setSigner. A signer whose account takes real code stops counting; a 7702 delegation still works.

## Evidence

- [setUser](https://etherscan.io/address/0xc9b82badf090551a9c5ff6010bbdfb39587bd007#code) accepts a signature only when ecrecover returns the stored signer, and setSigner, admin-only, replaces it.
- The [stored signer](https://etherscan.io/address/0xc9b82badf090551a9c5ff6010bbdfb39587bd007#code) is zero at the block, so ticket 1's owner cannot set a user; with that slot set the same call passes.
- The [admin](https://etherscan.io/address/0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8) holds the role on the access-control contract, has no code, and its setSigner call succeeds at the block.

## Reviewer notes

### Mechanism

setUser (ERC4907VF.sol 41-71) hashes sender, tokenId, user, expires, orderId and timestamp, then requires _isValidSignature (58), a timestamp under 15 minutes old (62), the caller as owner or approved (66), and _setUser (138-155), which requires the ticket to be minted and writes _users[tokenId]. _isValidSignature (184-191) recovers with toEthSignedMessageHash().recover and compares the result with _signer; OpenZeppelin's recover reverts instead of returning address(0) (ECDSA.sol 152-155 and 23-27), so while _signer is zero no signature can pass. setSigner (VFTicket.sol 64-70) is onlyRole(getAdminRole()), which calls _controlContract.checkRole (AccessControlVFExtension.sol 16-19); the control contract 0xcdf8...1ecf answers getAdminRole() 0x00, and 0xefbf...b8a8, the token's deployer, an account without code and nonce 4,755, holds it: setSigner from that account succeeds at the block, from any other account it reverts. _signer is storage slot 11 (ERC721VF takes 0-8, _users 9, _executed 10) and holds zero; the code has no signer() getter. setUserAdmin (VFTicket.sol 146-152), minter-gated, sets the user without a signature, so only the signed self-service path is lost. Minting is active and not permanently locked; totalSupply is 10,255, and the contract holds none of its tickets.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A key already set: storage slot 11 is zero at the block and the code has no signer() getter; a real key's signature is refused, and the same call passes when that slot is overridden with the key.
- Ruled out: A path closed for good: setSigner from the admin role holder 0xefbf...b8a8 succeeds at the block, and 10,255 tickets exist, so owners can call setUser once a signer is set.
- Ruled out: An ERC-1271 path for a signer with real code: isValidSignature(bytes32,bytes) is absent from the code, and the recovered address is compared only with the stored one.
- Ruled out: A second signed entry: the source's only recover call is in _isValidSignature (line 189); setUserAdmin needs a minter role and no signature.
- Ruled out: A fixed gas amount: the recovery uses Solidity's built-in ecrecover, which forwards all gas, so this is not a fixed-gas finding.
- Ruled out: A replay: the study's record has no replay for this contract, so the evidence is source and calls at the block.
- Ruled out: A live signed path: the signer is unset, so the path is dormant; the tickets still trade (96 calls in the 90 days to the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
