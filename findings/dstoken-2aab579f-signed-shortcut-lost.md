---
id: dstoken-2aab579f-signed-shortcut-lost
format: 2
title: FG Nexus Inc. holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops, and only for a holder that moves its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  name: DSToken
  code: verified
  code_url: https://etherscan.io/address/0x6f6325f3e4c0a9ae20589eca8f9650198718160a#code
  proxy_of: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  copies: 18
  family: 6e64ee9827cbfba2a390abc09d927d23
  upgradeable: 'yes'
  admin: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders with a direct call, not a permit, once their accounts take real code.
evidence_level: source
checks:
- id: proxy-code
  code: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  is: contract
  bytes: 170
  says: '170 bytes of code at this address: a proxy, not the token logic'
  for:
  - evidence-3
- id: impl-slot
  storage: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  says: the implementation slot names 0x6f63...160a as the code this proxy runs
  for:
  - evidence-3
- id: contract-name
  source: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  file: contracts/token/DSToken.sol
  line: 28
  has: contract DSToken is StandardToken {
  says: the verified code that runs here declares the contract DSToken
  for:
  - evidence-3
- id: permit-fn
  selector: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs here has an EIP-2612 permit function
  for:
  - what
- id: approve-fn
  selector: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  fn: approve(address,uint256)
  says: the code that runs here has a direct approve function
  for:
  - what
- id: no-1271
  selector: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'no ERC-1271 function in the runtime code: a holder with real code is never asked'
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  file: contracts/token/ERC20PermitMixin.sol
  line: 84
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: permit-eq
  source: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  file: contracts/token/ERC20PermitMixin.sol
  line: 85
  has: 'require(signer == owner, "Permit: invalid signature");'
  says: permit accepts the signature only when the recovered address is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-body
  source: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  file: contracts/token/StandardToken.sol
  lines:
  - 172
  - 175
  has: _approve(msg.sender, _spender, _value);
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-from
  source: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  file: contracts/token/StandardToken.sol
  lines:
  - 147
  - 149
  has: require(_value <= allowances[_from][msg.sender], "Not enough allowance");
  says: an allowance lets a spender move the holder's own tokens
  for:
  - whose
- id: ecdsa-builtin
  source: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, given the gas the call has
  for:
  - notes
- id: permit-live
  call: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  data: '0xd505accf00000000000000000000000077d1c142c0e88a8391455111baea355da9fcfa22000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8c002c0cbd3b3447fa3b9cf0f504447fbdb4a0d0b933c5e4de570f878a8f6b9935e0853a847eb87b84d54099caefdf2af024183555061d8d527b265a19422cb5'
  is: 0x
  says: 'a permit signed by an account with no code is accepted at the block: the signed path is live'
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  data: '0xd505accf00000000000000000000000059c1eacec450c57dcb9b8725d0f96635c2b676ee000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8c002c0cbd3b3447fa3b9cf0f504447fbdb4a0d0b933c5e4de570f878a8f6b9935e0853a847eb87b84d54099caefdf2af024183555061d8d527b265a19422cb5'
  reverts_with: 'Permit: invalid signature'
  says: 'the same signature for another owner reverts: the recovered address must be the holder'
  for:
  - notes
- id: signer-eoa
  code: '0x77d1c142c0e88a8391455111baea355da9fcfa22'
  is: empty
  says: the account that signed the permit above has no code at the block
  for:
  - evidence-1
- id: approve-live
  call: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x77d1c142c0e88a8391455111baea355da9fcfa22'
  is: true
  says: a direct approve call by a holder returns true at the block
  for:
  - action
  - evidence-2
  - what
- id: name
  call: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  fn: name()(string)
  is: FG Nexus Inc.
  says: the token calls itself FG Nexus Inc. at the block
  for:
  - what
- id: supply
  call: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  fn: totalSupply()(uint256)
  is: 0
  says: the token reports no outstanding supply at the block
  for:
  - what
- id: wallets
  call: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  fn: walletCount()(uint256)
  is: 0
  says: no wallet holds a balance at the block
  for:
  - what
- id: paused
  call: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  fn: isPaused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0x2aab579f434fc4f8f288c371ba84a05120bd7be8'
  fn: owner()(address)
  is: '0x59c1eAcEc450c57Dcb9b8725d0F96635C2b676Ee'
  says: the token's owner is 0x59c1...76ee at the block
  for:
  - notes
- id: owner-role
  call: '0x7ed5ab5c1dd4014b66a51bb521c77f13b5aa17db'
  fn: getRole(address)(uint8)
  args:
  - '0x59c1eAcEc450c57Dcb9b8725d0F96635C2b676Ee'
  is: 1
  says: the token's owner holds role 1, the master role, at the block
  for:
  - notes
- id: issue-guard
  source: '0x6f6325f3e4c0a9ae20589eca8f9650198718160a'
  file: contracts/token/DSToken.sol
  line: 123
  has: onlyIssuerOrAbove
  says: issuing tokens requires the issuer or the master role
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns empty output for an account with real code and still recovers an EIP-7702 delegation
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2aab579f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FG Nexus Inc., a Securitize DSToken proxy of 0x6f6325f3: permit is a plain ECDSA recovery compared
    with the holder, with no ERC-1271 path, while approve is a direct call that works at the block. The token has
    no supply and no holder at the block: totalSupply and the raw share counter are 0, walletCount is 0, and totalIssued
    is 5e21 shares (5,000,000,000 tokens at 6 decimals), so the whole supply was issued and burned; the card speaks
    of future holders and the owner 0x59c1 holds the master role that issuance requires. The refuter agreed and
    closed the author''s unchecked point: the EIP-1967 admin slot is empty because this is a UUPS proxy whose implementation''s
    _authorizeUpgrade is onlyMaster, and the owner (no code, nonce 64, master role 1) calls upgradeToAndCall successfully
    at the block while a stranger''s call reverts Insufficient trust level. A real permit signature from a code-less
    account is accepted by the proxy and the same signature for another holder reverts Permit: invalid signature.
    INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and compares with the holder, no ERC-1271 selector exists, approve from the caller succeeds, and the UUPS owner can upgrade while the token has no supply or holder at the block."
  claims: "cb181783ea90bc5038a9ae592f10c3e49da2f2d80af0aef21f5122c25950de3b"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. No tokens are outstanding at the block: total supply and the wallet count are both zero.

## Evidence

- [permit](https://etherscan.io/address/0x6f6325f3e4c0a9ae20589eca8f9650198718160a#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x6f6325f3e4c0a9ae20589eca8f9650198718160a#code) sets the caller's own allowance with no signature, so the same act stays open.
- This address is a 170-byte proxy; every call runs the code at [0x6f63…160a](https://etherscan.io/address/0x6f6325f3e4c0a9ae20589eca8f9650198718160a#code).

## Reviewer notes

### Mechanism

This address is a 170-byte EIP-1967 proxy; its implementation slot names 0x6f6325f3e4c0a9ae20589eca8f9650198718160a, whose code every call runs. permit (ERC20PermitMixin.sol, lines 70-88) builds the EIP-712 digest from the holder's nonce, recovers the signer with OpenZeppelin's ECDSA.recover, which calls the ecrecover precompile and reverts ECDSAInvalidSignature when it returns the zero address, and requires the signer to equal the owner named in the call before it sets the allowance. It has no ERC-1271 branch and no code-size check. Under EIP-8151 the precompile returns nothing for an account with real code, so the recovery fails and permit reverts for that holder. approve (StandardToken.sol, lines 172-175) sets msg.sender's own allowance with no signature and is unaffected. At the block the token reports no outstanding supply (totalSupply 0, walletCount 0) and is not paused; its owner 0x59c1eacec450c57dcb9b8725d0f96635c2b676ee holds the master role that issuance requires, so new holders can appear.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: a holder with real code asked another way: neither ERC-1271 selector is in the runtime code, and permit has no code-size branch.
- Ruled out: a missing direct path: approve sets the caller's own allowance with no signature and returns true at the block.
- Ruled out: a closed or dormant path: the token is not paused, its owner holds the master role that issuance requires, and a permit signed by an account with no code is accepted at the block.
- Ruled out: a break with nobody migrating: no replay of this contract is on record, and permit passes no fixed gas amount to the recovery (Solidity's ecrecover builtin, given the gas the call has), so the dearer recovery does not fail it.
- Ruled out: a signature another party holds and the contract re-checks later: permit is checked in the same call that uses it, and it is the holder's own approval.
- Ruled out: another address's state: the header and every read here are this address's own, and the other addresses that run this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
