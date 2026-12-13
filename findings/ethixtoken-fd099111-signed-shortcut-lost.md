---
id: ethixtoken-fd099111-signed-shortcut-lost
format: 2
title: Ethix holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; approve by direct call sets the allowance,
  so nothing is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd09911130e6930bf87f2b0554c44f400bd80d3e'
  name: EthixToken
  code: verified
  code_url: https://etherscan.io/address/0x37679620e989fd42a87d3780bff6047335b0a2c1#code
  proxy_of: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0e0f447be0058ba019a59dbffc24563d8fe66029'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call still sets the
  allowance.
evidence_level: source
checks:
- id: permit-body
  source: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  file: contracts/token/bases/BaseTokenUpgradeable.sol
  lines:
  - 32
  - 44
  has: 'require(_holder == ecrecover(digest, _v, _r, _s), ''Token: invalid-permit'');'
  says: permit builds its digest and requires the recovered address to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-digest
  source: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  file: contracts/token/bases/BaseTokenUpgradeable.sol
  line: 38
  has: abi.encode(PERMIT_TYPEHASH, _holder, _spender, _nonce, _expiry, _allowed)
  says: the digest binds the holder, spender, nonce, expiry and allowed flag
  for:
  - notes
- id: permit-approve
  source: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  file: contracts/token/bases/BaseTokenUpgradeable.sol
  line: 48
  has: _approve(_holder, _spender, _amount);
  says: after the check, permit sets the holder's allowance
  for:
  - what
- id: permit-fn
  selector: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)
  says: the implementation's code carries this permit function
  for:
  - notes
- id: approve-fn
  selector: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  fn: approve(address,uint256)
  says: the implementation's code carries the ERC-20 approve function
  for:
  - evidence-2
- id: approve-direct
  source: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 142
  - 145
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
- id: no-1271-legacy
  bytecode: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-3
- id: permit-accepted
  call: '0xfd09911130e6930bf87f2b0554c44f400bd80d3e'
  data: '0x8fcbaf0c00000000000000000000000095155ae6f6dfbcf1962083df9a8654e6caa51dda000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c967652c0b2bb7e61a1668767f6b8ae76f7a6806d40bb3a1c20a1dac83eb97de377bff9a42ee965bef9447cf9e8449abb085a92ab0477a506861c9d4099ca3b3c'
  is: 0x
  says: a permit signed for a fresh address is accepted at the block and returns no data
  for:
  - evidence-1
- id: permit-wrong-holder
  call: '0xfd09911130e6930bf87f2b0554c44f400bd80d3e'
  data: '0x8fcbaf0c0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c967652c0b2bb7e61a1668767f6b8ae76f7a6806d40bb3a1c20a1dac83eb97de377bff9a42ee965bef9447cf9e8449abb085a92ab0477a506861c9d4099ca3b3c'
  reverts_with: 'Token: invalid-permit'
  says: the same signature under another holder reverts, so the comparison is against the holder
  for:
  - evidence-1
- id: name
  call: '0xfd09911130e6930bf87f2b0554c44f400bd80d3e'
  fn: name()(string)
  is: Ethix
  says: the proxy answers with the token's own state, so the implementation's code runs here
  for:
  - notes
- id: domain
  call: '0xfd09911130e6930bf87f2b0554c44f400bd80d3e'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xb797908f22fa2c728256dc2ed507360eaf227941684413c639800e11f709a110'
  says: the EIP-712 domain separator is set for this address
  for:
  - notes
- id: supply
  call: '0xfd09911130e6930bf87f2b0554c44f400bd80d3e'
  fn: totalSupply()(uint256)
  is: 99599999000000000000000000
  says: 99,599,999 ETHIX exist at the block
  for:
  - what
- id: impl-slot
  storage: '0xfd09911130e6930bf87f2b0554c44f400bd80d3e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  says: the EIP-1967 implementation slot names 0x37679620e989fd42a87d3780bff6047335b0a2c1
  for:
  - notes
- id: admin-slot
  storage: '0xfd09911130e6930bf87f2b0554c44f400bd80d3e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0e0f447be0058ba019a59dbffc24563d8fe66029'
  says: the proxy's admin slot names 0x0e0f447be0058ba019a59dbffc24563d8fe66029
  for:
  - notes
- id: upgrade-src
  source: '0xfd09911130e6930bf87f2b0554c44f400bd80d3e'
  file: contracts/proxy/AdminUpgradeabilityProxy.sol
  line: 88
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: only the admin can replace the implementation
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - what
- id: impl-name
  call: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  fn: name()(string)
  is: ''
  says: the implementation answers no name from its own storage
  for:
  - notes
- id: impl-supply
  call: '0x37679620e989fd42a87d3780bff6047335b0a2c1'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation holds no supply of its own
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fd099111, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ETHIX (EthixToken), a 2,261-byte proxy at 0xfd099111 of 0x37679620 with verified source: permit (BaseTokenUpgradeable.sol:43)
    recovers with ecrecover and requires the signer to equal the holder, neither ERC-1271 selector is in the implementation''s
    runtime, and approve sets the same allowance by direct call, so a holder whose account takes real code loses
    only the signed way. The card stands on the proxy: a signature over the proxy''s own domain executes at the
    proxy while the same permit reverts at the implementation, whose storage is empty and answers empty name and
    0 supply. The refuter re-ran the implementation''s runtime with the proxy''s storage in py-evm and the precompile
    returning empty (the EIP''s rule for an account with code): the valid signature reverts Token: invalid-permit
    and no forged permit passed. The proxy''s EIP-1967 admin 0x0e0f447b can replace the implementation with upgradeTo
    if the team wants an ERC-1271 path. The /bin/bash is only the held figure; the proxy holds 550.43 ETHIX of its
    own unpriced token. The refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the recovered address to equal the holder, a signed permit is accepted at the proxy while the same signature under another holder reverts, no ERC-1271 selector exists, and approve needs no signature."
  claims: "df24f500286392b74a4464ddde61495f0956797677087bea03f31fbe7c85708f"
related: []
---

## What happens

Ethix lets a holder approve a spender with a signed message, or by calling approve directly. A holder whose account takes real code loses the signed way: the signature check returns no address for an account with code. An EIP-7702 delegation still signs. 99,599,999 ETHIX exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x37679620e989fd42a87d3780bff6047335b0a2c1#code) requires the recovered address to equal the holder; a signed permit is accepted at the block, and the same signature under another holder reverts.
- [approve](https://etherscan.io/address/0x37679620e989fd42a87d3780bff6047335b0a2c1#code) sets the caller's own allowance and needs no signature.
- Nothing in the [code](https://etherscan.io/address/0x37679620e989fd42a87d3780bff6047335b0a2c1#code) asks the holder's account: neither isValidSignature selector is present.

## Reviewer notes

### Mechanism

permit (BaseTokenUpgradeable.sol, lines 22-49) builds an EIP-712 digest from DOMAIN_SEPARATOR and PERMIT_TYPEHASH with the holder, spender, nonce, expiry and allowed flag (line 38), then requires _holder == ecrecover(digest, v, r, s) (line 43): the precompile is called directly, with no ERC-1271 branch and no test of the holder's code. It then sets the holder's allowance to the maximum or zero (lines 46-48). approve (ERC20Upgradeable.sol, lines 142-145) sets the caller's own allowance with no signature. The address users call is an AdminUpgradeabilityProxy: its EIP-1967 slots name 0x37679620e989fd42a87d3780bff6047335b0a2c1 as the implementation and 0x0e0f447be0058ba019a59dbffc24563d8fe66029 as the admin, which alone can call upgradeTo (AdminUpgradeabilityProxy.sol, line 88). The implementation's own storage is empty (no name, no supply, no domain separator), so the token lives in this proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or account-code path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and permit has no branch on the holder's code.
- Ruled out: a permit that does not work: a permit signed for a fresh address is accepted at the block and returns no data, while the same signature under another holder reverts 'Token: invalid-permit'.
- Ruled out: an uninitialized or retired token: the proxy answers 'Ethix', its EIP-712 domain separator is set, and 99,599,999 ETHIX exist at the block.
- Ruled out: the implementation as a card of its own: its own storage is empty, so no one uses it alone and the token's state is read through this proxy.
- Ruled out: another signed function on this code: the token's verified source recovers a signature only in permit; transferAndCall and approve are direct calls.
- Ruled out: a replay or a real transaction: the dossier holds no replay of this code and no call to this address in its use leads, so the card rests on source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
