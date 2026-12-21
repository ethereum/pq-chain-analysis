---
id: wquil-8143182a-signed-shortcut-lost
format: 2
title: wQUIL holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8143182a775c54578c8b7b3ef77982498866945d'
  name: wQUIL
  code: verified
  code_url: https://etherscan.io/address/0x8143182a775c54578c8b7b3ef77982498866945d#code
  copies: 1
  admin: '0xe35f2aae042640d56c50b3c1b90baf7d59c7cacc'
value:
  usd: 5388
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: name
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: symbol()(string)
  is: wQUIL
  says: the token's symbol is wQUIL
  for:
  - what
- id: permit-sel
  selector: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: this code has the permit function
  for:
  - action
  - what
- id: src-recover
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: src-permit
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 70
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to be the named holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oz-zero
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: "address signer = ecrecover(hash, v, r, s);\n        if (signer == address(0)) {\n            return (address(0),\
    \ RecoverError.InvalidSignature);"
  says: an empty ecrecover answer is treated as an invalid signature
  for:
  - what
- id: src-approve
  source: '0x8143182a775c54578c8b7b3ef77982498866945d'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: "function approve(address spender, uint256 amount) public virtual override returns (bool) {\n        address\
    \ owner = _msgSender();\n        _approve(owner, spender, amount);"
  says: approve sets the caller's own allowance
  for:
  - evidence-2
- id: approve-plain
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x0000000000000000000000000000000000005678'
  is: true
  says: approve works from a plain address with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8143182a775c54578c8b7b3ef77982498866945d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x8143182a775c54578c8b7b3ef77982498866945d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: totalSupply()(uint256)
  is: '90228540037313198'
  says: 902,285,400.37313198 wQUIL exist (8 decimals)
  for:
  - what
- id: owner-bal
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe35f2aae042640d56c50b3c1b90baf7d59c7cacc'
  is: 0
  says: the owner 0xe35f2aae holds no wQUIL
  for:
  - what
  - whose
- id: h1
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9642b23ed1e01df1092b92641051881a322f5d4e'
  is: '2168843175162245'
  says: the largest holder 0x9642b23e holds 21,688,431.75 wQUIL, 2.4%
  for:
  - what
  - whose
- id: h2
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '1336546463937757'
  says: holder 0x00000000 (a contract) holds 13,365,464.64 wQUIL
  for:
  - what
  - whose
- id: h3
  call: '0x8143182a775c54578c8b7b3ef77982498866945d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x106cc8f096a15b55dcf07407f7e314d357e29c70'
  is: '1201000000000000'
  says: holder 0x106cc8f0 holds 12,010,000 wQUIL
  for:
  - what
  - whose
- id: d1
  code: '0x813f545744f9d4c3873290c092b1239db40dfc83'
  is: delegation
  says: holder 0x813f5457 has an EIP-7702 delegation
  for:
  - what
- id: recent
  logs: '0x8143182a775c54578c8b7b3ef77982498866945d'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 26
  says: 26 wQUIL transfers in the 2,000 blocks to the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8143182a-sig, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (wQUIL): OpenZeppelin permit, ECDSA only, no ERC-1271, beside approve; 9,669
    holders rebuilt from Transfer logs (largest 2.40%, owner none); permit transactions have tens of thousands of
    gas to spare, including CoW hooks (fixed 80,000 or 160,000, permit needs 51,324). INFORMATIONAL PQ-19, liveness,
    users. Refuter agreed with no objection.'
related: []
---

## What happens

wQUIL lets its 9,669 holders approve by an ECDSA permit or by a direct approve; the largest holds 2.4% of the supply and the owner none. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps it. wQUIL is in use: 26 transfers in the 2,000 blocks to the block.

## Evidence

- [permit](https://etherscan.io/address/0x8143182a775c54578c8b7b3ef77982498866945d#code) recovers the signer with ECDSA and requires it to equal the named holder; the code has no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x8143182a775c54578c8b7b3ef77982498866945d#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

wQUIL (Wrapped QUIL, verified) is a thirdweb ERC20SignatureMint token with OpenZeppelin ERC20Permit. permit (ERC20Permit lines 54-73) checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers it with ECDSA.recover (line 69), which reverts when ecrecover gives the zero address, and requires the result to equal the named holder (line 70); it never asks the holder's account, and the code holds no ERC-1271 selector. approve (ERC20 lines 136-140) sets the caller's allowance with no signature. Under EIP-8151 a holder whose account has real code cannot produce a recovering signature, so permit fails for it while approve keeps working; an EIP-7702 delegation still recovers. Holders: balances rebuilt from all 507,691 Transfer logs (2,000-block windows from creation at block 19,858,699; not re-runnable as one check) give 9,669 addresses whose balances add up to the whole supply of 902,285,400.37313198 wQUIL; the largest, 0x9642b23ed1e01df1092b92641051881a322f5d4e (no code), holds 21,688,431.75 (2.4%); of the 60 largest, 50 have no code, 8 an EIP-7702 delegation and 2 are contracts. The owner holds none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor 0x20c13b0b; its only delegatecall is Multicall's call into this contract itself.
- Ruled out: an unused address: 26 transfers in the 2,000 blocks to the block, 9,669 holders and 5,393.44 USDT held at the token's own address.
- Ruled out: the owner-signed mint (mintWithSignature): a stored key, not the holder's own; it is the separate card wquil-8143182a-rotate-signer-before-migrating on this address.
- Ruled out: a conflict with filed cards: contract-b395c7f6-signed-shortcut-lost (Quil Qat, same code) judges permit the same way.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
