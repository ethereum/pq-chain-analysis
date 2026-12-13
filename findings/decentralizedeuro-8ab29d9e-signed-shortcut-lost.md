---
id: decentralizedeuro-8ab29d9e-signed-shortcut-lost
format: 2
title: dEURO holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and that holder can still approve and transfer directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ab29d9eb5343fe6029158340b462e4ee9caf23a'
  name: DecentralizedEURO
  code: verified
  code_url: https://etherscan.io/address/0x8ab29d9eb5343fe6029158340b462e4ee9caf23a#code
  copies: 4
  family: 4dae932e7b5b21d6c8a649ab29af6dd4
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve and transfer directly; their permits and signed transfers
  stop working.
evidence_level: source
checks:
- id: permit
  source: '0x8ab29d9eb5343fe6029158340b462e4ee9caf23a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the owner's approval with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-cmp
  source: '0x8ab29d9eb5343fe6029158340b462e4ee9caf23a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
- id: auth
  source: '0x8ab29d9eb5343fe6029158340b462e4ee9caf23a'
  file: contracts/impl/ERC3009.sol
  line: 164
  has: require(ECDSA.recover(hash, v, r, s) == from, _INVALID_SIGNATURE_ERROR);
  says: signed transfers require the recovered address to be the payer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x8ab29d9eb5343fe6029158340b462e4ee9caf23a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 branch
  for:
  - what
- id: direct-transfer
  source: '0x8ab29d9eb5343fe6029158340b462e4ee9caf23a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 104
  - 106
  has: _transfer(owner, to, value);
  says: a holder can transfer its tokens by calling transfer itself
  for:
  - action
  - justification
  - what
  - whose
- id: direct-approve
  source: '0x8ab29d9eb5343fe6029158340b462e4ee9caf23a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: a holder can approve a spender by calling approve itself
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x8ab29d9eb5343fe6029158340b462e4ee9caf23a'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-8ab29d9e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: dEURO (DecentralizedEURO, verified): permit, transferWithAuthorization, receiveWithAuthorization
    and cancelAuthorization accept only an ECDSA signature from the holder, no ERC-1271 path, not a proxy, recovery
    with all gas; holders keep approve and transfer by direct call. Re-rated LOW to INFORMATIONAL, PQ-19 (migration
    notice). Dormant at the block (totalSupply and the reserve''s supply 0, no ETH, no calls in 90 days) but new
    tokens can still be minted, so it stays an address in use. The family''s 4 addresses are not named in the dossier.
    Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and the node reads; replays, where cited, come from the study record"
  claims: "77c5a9386652bd5dd2d0d385cd18b4544a8b59c0f5c978957d9e203b6d26e637"
related: []
---

## What happens

This euro token's permit and signed transfers accept a holder's ECDSA signature only. A holder whose account takes real code loses them; an EIP-7702 delegation keeps working, and direct approve and transfer still work. At the block this deployment has no tokens in circulation.

## Evidence

- [permit](https://etherscan.io/address/0x8ab29d9eb5343fe6029158340b462e4ee9caf23a#code) recovers the signer with ECDSA and requires the owner; transferWithAuthorization does the same for the payer.
- [totalSupply](https://etherscan.io/address/0x8ab29d9eb5343fe6029158340b462e4ee9caf23a#readContract) is zero at the block.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 61-62) recovers the signer with ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 148), and reverts unless it equals owner. transferWithAuthorization and receiveWithAuthorization (ERC3009.sol line 164) and cancelAuthorization (line 138) require the recovered address to equal the payer or authorizer. Under EIP-8151 an owner whose account has real code recovers nothing, so these signed paths stop for it; there is no ERC-1271 branch. The owner can still call approve and transfer itself (ERC20.sol lines 104-106 and 127-129). The deployment is dormant: totalSupply is 0 at block 26,438,999, so nobody holds tokens to sign for; tokens appear only when a minter mints (mint, DecentralizedEURO.sol lines 189-190, minterOnly).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: permit and the ERC3009 functions compare only the ecrecover result (ERC20Permit lines 61-62, ERC3009 lines 138 and 164).
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards all gas (ECDSA.sol line 148).
- Ruled out: a signature another party holds and the contract rechecks later: an authorization not yet executed also fails after its signer migrates, but the signer can stop it anyway by spending the balance with a direct transfer, so this is a notice.
- Ruled out: other addresses with this code: the study counts 4 in the family; the dossier names none, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
