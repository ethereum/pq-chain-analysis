---
id: blockcellar-46b96e2d-rotate-signer-before-migrating
format: 2
title: BlockCellar NFT sales stop if the minter key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the minter key's account takes real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414'
  name: BlockCellar
  code: bytecode
  code_url: https://etherscan.io/address/0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414#code
  proxy_of: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  copies: 2
  family: 31857633e3cf78ddfb43c3d898c80e7a
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a new key and revoke the old one before the minter key's account takes real code.
evidence_level: bytecode
checks:
- id: verify
  bytecode: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  has: 5b600080806117c184612c0c565b9050
  says: the purchase check computes the voucher's signer before the role check
  for:
  - evidence-1
  - what
- id: minter
  bytecode: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  has: 6117ed7f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a682611771565b6118435760405162461bcd60e51b815260206004820152602160248201527f5369676e617475726520696e76616c6964206f7220756e617574686f72697a65
  says: the code checks MINTER_ROLE for the signer and reverts 'Signature invalid or unauthorized' otherwise
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the precompile that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: zero
  bytecode: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  has: 6001600160a01b038116613eaa57600060019250925050
  says: a zero recovered address is turned into an error result
  for:
  - what
- id: nozero
  call: '0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address does not hold the minter role
  for:
  - what
- id: no1271
  selector: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 function selector
  for:
  - what
- id: no1271legacy
  bytecode: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - what
- id: grant
  selector: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  fn: grantRole(bytes32,address)
  says: the code has a grantRole function
  for:
  - action
  - justification
  - what
- id: revoke
  selector: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  fn: revokeRole(bytes32,address)
  says: the code has a revokeRole function
  for:
  - action
- id: grantsim
  call: '0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x903b5fce0376898d61cc87bebbecc58c441dc15c'
  is: 0x
  says: grantRole of the minter role to a new key, sent from 0x903b5fce0376898d61cc87bebbecc58c441dc15c, does not
    revert at the block
  for:
  - action
  - justification
- id: roleadmin
  call: '0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role grants and revokes the minter role
  for:
  - action
  - justification
  - what
- id: isminter
  call: '0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x903b5fce0376898d61cc87bebbecc58c441dc15c'
  is: true
  says: 0x903b5fce0376898d61cc87bebbecc58c441dc15c holds the minter role
  for:
  - action
  - evidence-2
  - what
- id: isadmin
  call: '0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x903b5fce0376898d61cc87bebbecc58c441dc15c'
  is: true
  says: 0x903b5fce0376898d61cc87bebbecc58c441dc15c holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x903b5fce0376898d61cc87bebbecc58c441dc15c'
  is: empty
  says: 0x903b5fce0376898d61cc87bebbecc58c441dc15c has no code
  for:
  - evidence-2
- id: paused
  call: '0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: name
  call: '0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414'
  fn: name()(string)
  is: BlockCellar
  says: the token's name is BlockCellar
  for:
  - name
- id: namestr
  bytecode: '0x96deb770103bbbd7fa332ea606fdc59f3e48010b'
  has: 426c6f636b43656c6c61722e6275726e
  says: the code's revert strings name the contract BlockCellar
  for:
  - name
- id: usdc
  storage: '0x46b96e2d84cd2467b8b0b9e9baf94c259ddbe414'
  slot: '0x1fc'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: slot 0x1fc holds the USDC token address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46b96e2d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card does not say the contract is dormant (no call in the 90 days to the block);
    it should say so beside ''not paused'', and add a check for ''for USDC'' (slot 0x1fc holds USDC). (the card
    was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: BlockCellar vouchers need one minter-role key, which
    can grant the role to a new key today; dormant. Refuter''s objections (dormant sale; USDC) were fixed by the
    author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "67652fee1579daa46ee6d1cb704b0bba62df3269071746aa11952a5ef66d6b0c"
related: []
---

## What happens

It sells NFTs for USDC on vouchers signed by minter 0x903b5fce0376898d61cc87bebbecc58c441dc15c. The sale is dormant (no calls in 90 days), though nothing pauses it. If that account takes real code, its vouchers fail until the admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x96deb770103bbbd7fa332ea606fdc59f3e48010b#code) recovers the voucher's signer with ECDSA and reverts unless that signer holds the minter role.
- [The key 0x903b5fce0376898d61cc87bebbecc58c441dc15c](https://etherscan.io/address/0x903b5fce0376898d61cc87bebbecc58c441dc15c) is a plain account that holds both the minter role and the admin role.

## Reviewer notes

### Mechanism

Unverified UUPS implementation 0x96deb770103bbbd7fa332ea606fdc59f3e48010b behind this EIP-1967 proxy (ERC-721 with AccessControl). Two purchase functions (selectors 0x9496fbde and 0xc9193c25, the second first passing the buyer's permit to the payment token) jump to one internal check at offset 0x17b4: it hashes the voucher (0x2c0c) and recovers its signer with OpenZeppelin ECDSA (STATICCALL to the precompile forwarding all gas, offset 0x3e70; a zero result returns InvalidSignature and reverts 'ECDSA: invalid signature'), then calls hasRole(MINTER_ROLE, signer) (offset 0x1771, mapping at slot 0xfb) and reverts 'Signature invalid or unauthorized' unless it holds. It then checks the voucher expiry, the buyer's USDC allowance and balance, pulls the USDC and mints or transfers the NFT. One key is enough on this path: any single holder of MINTER_ROLE. getRoleAdmin(MINTER_ROLE) is DEFAULT_ADMIN_ROLE; 0x903b5fce0376898d61cc87bebbecc58c441dc15c holds both roles and has no code, and an eth_call of grantRole from it at the block succeeds, so the rotation can run today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile is preceded by GAS (offset 0x3e6f-0x3e70).
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code, and no contract is known to rely on this contract's signature answer.
- Ruled out: an unset key: 0x903b5fce0376898d61cc87bebbecc58c441dc15c holds the minter role, and the zero address does not.
- Ruled out: a voucher another party relied on (PQ-15): the voucher is checked in the same call that takes the buyer's payment, and the admin can revoke the signer's role without migrating.
- Ruled out: the buyer's permit in 0xc9193c25 is checked by the payment token, not by this contract.
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: the other address running this code is not part of this card.

### Questions

- Are there holders of the minter role or the admin role other than 0x903b5fce0376898d61cc87bebbecc58c441dc15c? The roles are not enumerable; only the RoleGranted logs show it.
- Is the sale still in use? No check here shows a recent purchase.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
