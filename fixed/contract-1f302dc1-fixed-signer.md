---
id: contract-1f302dc1-fixed-signer
format: 2
title: Pool helper withdrawals stop if two of its three fixed signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Two of three fixed signers must sign; it breaks only after two of them move to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  name: "PoolRebalanceHelper"
  code: verified
  code_url: https://etherscan.io/address/0x1f302dc12a721f6a1d5b624079c2c4a607b4120f#code
  copies: 3
  family: 2e61a0b68fb95bbc9a5fdb5764912d8d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep at least two of the three signers free of real code, or deploy a new contract with new signers before
  they move.
evidence_level: bytecode
checks:
- id: signer0
  call: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x2A2A180373391915738aB1F89a1B258893361964'
  says: signer 0 stored in the contract
  for:
  - action
- id: signer1
  call: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x2f10e2358594fD72c7d9e2EEa137Ef1222c03bD5'
  says: signer 1 stored in the contract
  for:
  - action
- id: signer2
  call: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x18FC020A463E5cF0693BA88EDC91943a3D490eF4'
  says: signer 2 stored in the contract
  for:
  - action
- id: three
  call: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: the signer list holds exactly three entries
  for:
  - evidence-2
  - justification
  - what
- id: eoa0
  code: '0x2a2a180373391915738ab1f89a1b258893361964'
  is: empty
  says: signer 0 is a plain account at the block
  for:
  - evidence-2
- id: eoa1
  code: '0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5'
  is: empty
  says: signer 1 is a plain account at the block
  for:
  - evidence-2
- id: eoa2
  code: '0x18fc020a463e5cf0693ba88edc91943a3d490ef4'
  is: empty
  says: signer 2 is a plain account at the block
  for:
  - evidence-2
- id: min2
  call: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: withdrawETH(address,uint256,uint256,uint256,address[],bytes[])()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 1
  - - '0x2A2A180373391915738aB1F89a1B258893361964'
  - - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  reverts_with: invalid allSigners length
  says: one signer alone is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: same
  call: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: withdrawETH(address,uint256,uint256,uint256,address[],bytes[])()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 1
  - - '0x2A2A180373391915738aB1F89a1B258893361964'
    - '0x2A2A180373391915738aB1F89a1B258893361964'
  - - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
    - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  reverts_with: can not be same signer
  says: the same signer cannot count twice
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  call: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: withdrawETH(address,uint256,uint256,uint256,address[],bytes[])()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 1
  - - '0x2A2A180373391915738aB1F89a1B258893361964'
    - '0x2f10e2358594fD72c7d9e2EEa137Ef1222c03bD5'
  - - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
    - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  reverts_with: 'ECDSA: invalid signature'
  says: with two named signers the call goes on to recover each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes with the Ethereum signed-message prefix before recovering
  for:
  - what
- id: notallowed
  bytecode: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  has: 6e6f7420616c6c6f776564207369676e6572
  says: the code refuses a recovered signer outside its list (revert text 'not allowed signer')
  for:
  - what
- id: erc20w
  selector: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: withdrawErc20(address,uint256,address,uint256,uint256,address[],bytes[])
  says: a token withdrawal by signatures exists
  for:
  - what
- id: ethw
  selector: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: withdrawETH(address,uint256,uint256,uint256,address[],bytes[])
  says: an ETH withdrawal by signatures exists
  for:
  - what
- id: noseta
  selector: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: setSigners(address[])
  absent: true
  says: no setSigners function
  for:
  - action
  - evidence-2
  - justification
- id: nosetb
  selector: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: addSigner(address)
  absent: true
  says: no addSigner function
  for:
  - action
  - evidence-2
  - justification
- id: nosetc
  selector: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: transferOwnership(address)
  absent: true
  says: no owner role
  for:
  - action
  - evidence-2
  - justification
- id: noeth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  is: 0
  says: it holds no ETH
  for:
  - what
- id: nousdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  is: 0
  says: it holds no USDT, the token its deposit function moves
  for:
  - what
- id: usdt
  call: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: USDC_ADDRESS()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: its token constant is USDT
  for:
  - what
- id: stark
  call: '0x1f302dc12a721f6a1d5b624079c2c4a607b4120f'
  fn: STARKEX_ADDRESS()(address)
  is: '0xe53A6eD882Eb3f90cCe0390DDB04c876C5482E6b'
  says: it deposits into this StarkEx contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1f302dc1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: should not be empty; e.g. ''Keep two of the three signers as plain or EIP-7702 accounts,
    or deploy a new helper with new signers before they migrate''; whose: the card should say the helper moves the
    operator''s own pool liquidity (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified StarkEx deposit helper: withdrawals need ECDSA signatures from two different signers
    of a fixed three, with no setter or owner selector. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice:
    two signers must move their accounts to code; it holds nothing). Candidate on bytecode evidence. Reader corrections
    from the refuter: action added (keep two signers plain or redeploy). The refuter''s other point, whose, stays
    empty: only the row''s old note says it is the operator''s pool, and no check shows it.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 fixed ECDSA signers with no setter: node probes show min2, same-signer and ECDSA reverts, signers() length 3, all plain accounts, no setter selectors"
  claims: "48aac2b17d67b3801d44a809c24b4ec651c187197001eb5339994a8299c08edd"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the three code-less signers, the two-signature enforcement probed by eth_call and the setter-free selectors are all checked at the block"
  claims: "e38de2999a298b86e84bf9caef817c3afd35e6ec0ae08413a1ed154d78f6d85e"
related: []
---

## What happens

It deposits USDT into a StarkEx pool account and releases funds on signatures of two different signers from a fixed list of three. It recovers each signer with ECDSA, so a signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds nothing at the block.

## Evidence

- [The withdrawal functions](https://etherscan.io/address/0x1f302dc12a721f6a1d5b624079c2c4a607b4120f#code) refuse one signer or the same signer twice, then recover each signature with ECDSA.
- [The code](https://etherscan.io/address/0x1f302dc12a721f6a1d5b624079c2c4a607b4120f#code) has no function that changes its three signers; all three are plain accounts at the block.

## Reviewer notes

### Mechanism

The code (12,937 bytes) was read from bytecode. withdrawETH and withdrawErc20 take the signer addresses and their signatures. Probed by eth_call at the block: one signer reverts 'invalid allSigners length'; the same signer twice reverts 'can not be same signer'; two distinct listed signers with a bad signature reach OpenZeppelin ECDSA.recover ('ECDSA: invalid signature'), applied to an eth_sign-prefixed hash. A recovered address outside the list reverts 'not allowed signer'. The signers live in a dynamic array at slot 1 (length 3), read through signers(uint256). The runtime has eleven selectors: five constant getters, signers, isAllowedSigner, calcSigHash, withdrawETH, withdrawErc20 and deposit; none writes the list. Its six SSTOREs write the reentrancy flag in slot 0 and fields of a keccak-addressed mapping (the 'repeated order' guard), not slot 1. deposit() moves the contract's USDT to the StarkEx contract for a fixed pool account. The recovery staticcall forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas budget for the recovery: the ecrecover staticcall passes GAS, all remaining gas.
- Ruled out: a way to replace the signers: no setter, owner or upgrade selector, no DELEGATECALL, and no SSTORE to the signer array's slot in the runtime code.
- Ruled out: an ERC-1271 path for signers with code: the code has no isValidSignature selector call (none of 0x1626ba7e or 0x20c13b0b was found as a call target).

### Questions

- Who holds the three signer keys (two have nonces 620 and 1,777)? The action stays empty until that is shown.
- Nobody called this address in the 90 days to the block; whether the operator still routes rebalance funds through it is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
