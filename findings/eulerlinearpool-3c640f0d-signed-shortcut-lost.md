---
id: eulerlinearpool-3c640f0d-signed-shortcut-lost
format: 2
title: Holders of bb-e-USDT lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; a direct approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  name: EulerLinearPool
  code: verified
  code_url: https://etherscan.io/address/0x3c640f0d3036ad85afa2d5a9e32be651657b874f#code
  copies: 5
  family: 84da554e2ed3b46ad26a7b41cfb5d4cb
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit before moving the account to real
  code.
evidence_level: source
checks:
- id: sym
  call: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  fn: symbol()(string)
  is: bb-e-USDT
  says: the token's symbol is bb-e-USDT
  for:
  - justification
- id: ecrecover
  source: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: recoveredAddress == account
  says: the recovered address must equal the account; no ERC-1271 call in this function
  for:
  - evidence-1
  - justification
  - what
- id: permitsrc
  source: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  lines:
  - 51
  - 53
  has: _ensureValidSignature(owner, structHash
  says: permit validates the owner's signature, then sets the allowance, with no pause or flag check
  for:
  - evidence-1
  - what
- id: approvesrc
  source: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 149
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance
  for:
  - evidence-3
  - what
- id: permitok
  call: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1000000000000000000'
  - '4102444800'
  - 27
  - '0x8d937bca3b09a099ab814f87209a21f65939b099d9086407af0bae8cde49a0e6'
  - '0x42b9dcce5684c0be4e14cdfa1287ac48803815597b611446ee9c6b220881f05d'
  says: a permit signed by the owner's own key executes at the block
  is: ''
  for:
  - evidence-1
  - what
  - whose
- id: permitbad
  call: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1000000000000000000'
  - '4102444800'
  - 28
  - '0xfb24f1c13edca6b1253570574d2bdb30178845c37e95d7f975ac6f5bfb019663'
  - '0x7feae07f0d9ea2f48496d294a0e560f825bf4d0d36885bc487afec1844a971b6'
  says: a permit for the same owner signed by another key is refused
  reverts_with: BAL#504
  for:
  - evidence-2
  - what
- id: stub
  call: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x00000000000000000000000000000000000000aa'
  - '1000000000000000000'
  - '4102444800'
  - 27
  - '0x02e09d47aa8c32b9b415fad3e8cbca3eb17a8126fac6a0602bbe1aaab09c803f'
  - '0x3e376ed5c7a4eb646a7a5d12718ee25dd2ea50a4b44d5d4fff4fddc0c43ebee6'
  says: the owner address has code answering the final ERC-1271 magic value, and a permit signed by another key
    is still refused
  reverts_with: BAL#504
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stub2
  call: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x00000000000000000000000000000000000000aa'
  - '1000000000000000000'
  - '4102444800'
  - 27
  - '0x02e09d47aa8c32b9b415fad3e8cbca3eb17a8126fac6a0602bbe1aaab09c803f'
  - '0x3e376ed5c7a4eb646a7a5d12718ee25dd2ea50a4b44d5d4fff4fddc0c43ebee6'
  says: the owner address has code answering the legacy magic value, and a permit signed by another key is still
    refused
  reverts_with: BAL#504
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f20c13b0b0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-2
  - what
- id: approveok
  call: '0x3c640f0d3036ad85afa2d5a9e32be651657b874f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1000000000000000000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: a direct approve from an account succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c640f0d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit compares the ecrecover result with the owner
    with no ERC-1271 branch or pause guard; live as read; a direct approve works.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover to owner (EOASignaturesValidator.sol:88-91), no ERC-1271 branch or pause guard; permitok shows the path live; direct approve works (ERC20.sol:148)."
  claims: "bc6c354883d895528c7fa522cac21d1b7434ca6fa1f3cd607bd584da15f1d85d"
related: []
---

## What happens

The token accepts a permit when ecrecover returns the owner named in the call. Under the proposed change an owner whose account takes real code is not recovered, and the contract does not ask that account through ERC-1271, so its permit fails. A direct approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x3c640f0d3036ad85afa2d5a9e32be651657b874f#code) accepts a signature only if ecrecover returns the owner named in the call, then sets the allowance.
- [A permit signed by another key](https://etherscan.io/address/0x3c640f0d3036ad85afa2d5a9e32be651657b874f#code) is refused for an owner address whose code answers ERC-1271 with either magic value.
- [approve](https://etherscan.io/address/0x3c640f0d3036ad85afa2d5a9e32be651657b874f#code) sets the caller's own allowance and succeeds.

## Reviewer notes

### Mechanism

permitsrc: permit passes the owner and a 65-byte signature to the validator, then calls _approve. ecrecover and match: the validator compares the ecrecover result with the owner. permitok: a valid owner signature passes at the block, so the path is live. stub and stub2: an owner address with code answering either ERC-1271 magic value still needs the key's signature, so no ERC-1271 branch. approveok: the direct path works.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: erc1271: stub and stub2 show a signature by another key is refused even when the owner address has code answering a magic value.
- Ruled out: direct-path: approvesrc and approveok show approve works for the holder.
- Ruled out: path-closed: permitsrc shows no pause or flag guard and permitok executes at the block.
- Ruled out: other addresses running this code were not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
