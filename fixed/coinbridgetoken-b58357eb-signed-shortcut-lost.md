---
id: coinbridgetoken-b58357eb-signed-shortcut-lost
format: 2
title: RealToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb58357eb374d9b393a3d00577414f33aee95c2bd'
  name: CoinBridgeToken
  code: verified
  code_url: https://etherscan.io/address/0x70be90cd788bef69d52b0d6e767efe3b289bd0b4#code
  proxy_of: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  copies: 780
  family: e09bc52b90d9182da0197209a6ff6f09
  upgradeable: 'yes'
  admin: '0xca8e49cd1f5c82fed96dee64d7a2fbcdd6b06be4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and signed authorisations stop once their account takes real code; approve and
  transfer keep working.
evidence_level: source
checks:
- id: proxy-slot
  storage: '0xb58357eb374d9b393a3d00577414f33aee95c2bd'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x00000000000000000000000070be90cd788bef69d52b0d6e767efe3b289bd0b4'
  says: the proxy's implementation slot points at the CoinBridgeToken code at 0x70be90cd
  for:
  - proxy_of
- id: impl
  source: '0xb58357eb374d9b393a3d00577414f33aee95c2bd'
  file: AdminUpgradeabilityProxy.sol
  line: 129
  has: IMPLEMENTATION_SLOT = 0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3
  says: the proxy delegates to the address in this slot
  for:
  - name
  - proxy_of
  - what
- id: proxy-admin
  storage: '0xb58357eb374d9b393a3d00577414f33aee95c2bd'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000ca8e49cd1f5c82fed96dee64d7a2fbcdd6b06be4'
  says: the proxy's admin slot holds 0xca8e49cd
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  source: '0xb58357eb374d9b393a3d00577414f33aee95c2bd'
  file: AdminUpgradeabilityProxy.sol
  line: 266
  has: function upgradeTo(address newImplementation) external ifAdmin
  says: the admin can replace the implementation
  for:
  - admin
  - upgradeable
- id: impl-name
  source: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  file: contracts/token/CoinBridgeToken.sol
  line: 51
  has: contract CoinBridgeToken is Initializable, BridgeToken {
  says: the implementation is CoinBridgeToken
  for:
  - name
- id: name
  call: '0xb58357eb374d9b393a3d00577414f33aee95c2bd'
  fn: name()(string)
  is: RealToken S 14294 Cherrylawn St Detroit MI
  says: the token's name at this address
  for:
  - what
- id: supply
  call: '0xb58357eb374d9b393a3d00577414f33aee95c2bd'
  fn: totalSupply()(uint256)
  is: '1370000000000000000000'
  says: the token has a supply of 1,370 tokens held by its holders
  for:
  - whose
- id: permit-match
  source: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  file: contracts/token/BridgeToken.sol
  line: 198
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit requires the recovered address to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  file: contracts/token/BridgeToken.sol
  line: 202
  has: _approve(owner, spender, value);
  says: permit sets an allowance over the holder's own tokens
  for:
  - whose
- id: twa-match
  source: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  file: contracts/token/BridgeToken.sol
  line: 241
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: transferWithAuthorization requires the recovered address to be the sender
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  file: contracts/token/utils/ECRecover.sol
  lines:
  - 70
  - 71
  has: address signer = ecrecover(digest, v, r, s);
  says: every signed path recovers the signer with ecrecover and requires a non-zero result
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  file: contracts/token/abstract/BridgeERC20.sol
  lines:
  - 314
  - 316
  has: _approve(_msgSender(), _spender, _value);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0x70be90cd788bef69d52b0d6e767efe3b289bd0b4'
  file: contracts/token/abstract/BridgeERC20.sol
  lines:
  - 231
  - 241
  has: '_msgSender(), '
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b58357eb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A RealToken (CoinBridgeToken behind a ZeppelinOS proxy) whose permit and EIP-3009 authorisations
    accept only an ECDSA signature recovering the holder, beside direct approve and transfer: a migration notice,
    INFORMATIONAL under PQ-19 (was LOW). Fix: tell holders. Author corrected proxy_of, upgradeable and admin with
    checks; refuter agreed. No reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and *WithAuthorization require EIP712.recover==holder via ecrecover (BridgeToken.sol:198,241; ECRecover.sol:70), no 1271; approve/transfer act for _msgSender (BridgeERC20.sol:231,314)"
  claims: "6c11d27c14d549a0f1c4e35005e9a762761b8e1095d793255bf195ff3168b041"
related: []
---

## What happens

This upgradeable token, RealToken S 14294 Cherrylawn St Detroit MI, lets holders approve and transfer by an ECDSA signature (permit and signed authorisations) or by a direct call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x70be90cd788bef69d52b0d6e767efe3b289bd0b4#code) and the signed transfer and approval authorisations accept only an ECDSA signature that recovers the holder.
- [approve and transfer](https://etherscan.io/address/0x70be90cd788bef69d52b0d6e767efe3b289bd0b4#code) let a holder act by a direct call, with no signature.

## Reviewer notes

### Mechanism

The address is a ZeppelinOS AdminUpgradeabilityProxy; its implementation slot holds 0x70be90cd (CoinBridgeToken, whose source carries Mt Pelerin's copyright) and its admin slot holds 0xca8e49cd, a contract that can call upgradeTo. The token owner (owner()) is 0xe02fd2f9. permit (BridgeToken.sol 178-203) builds an EIP-712 digest and requires EIP712.recover(...) == owner; transferWithAuthorization, approveWithAuthorization, increase/decreaseApprovalWithAuthorization and cancelAuthorization do the same against the named holder. EIP712.recover calls ECRecover.recover, which calls ecrecover and requires a non-zero result. Under EIP-8151 a holder whose account has real code recovers nothing, so these calls revert with SI01 or the ECRecover error. The same acts stay open by direct calls: approve, increaseApproval, decreaseApproval, transfer and transferFrom (BridgeERC20.sol) act for msg.sender, through the same processor as the signed paths.

### Checks

- Header facts: this address alone, at block 26,438,999; 780 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation's code holds neither 0x1626ba7e nor 0x20c13b0b, and EIP712.recover calls ECRecover only.
- Ruled out: an unused address: the proxy points at a live processor and the token reports a supply of 1,370 tokens at the block.
- Ruled out: a rated issue: nothing here fails under EIP-8151 with nobody migrating; ECRecover calls ecrecover without a fixed gas amount, and no replay is listed for this code.
- Ruled out: other copies: 779 more addresses run this code; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
