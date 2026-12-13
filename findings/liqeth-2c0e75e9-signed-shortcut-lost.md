---
id: liqeth-2c0e75e9-signed-shortcut-lost
format: 2
title: LiqETH holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c0e75e930fc72ced0725854c5e7a55566333f3f'
  name: LiqETH
  code: bytecode
  code_url: https://etherscan.io/address/0x2c0e75e930fc72ced0725854c5e7a55566333f3f#code
  proxy_of: '0xb6290431c286d1ab7eff1bd367bb713d06cd13ca'
  copies: 2
  family: 1cef2c2500943702a06d7c2242cd8b1f
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 233
impact: liveness
action: Tell holders to approve spenders with a direct approve before moving their accounts to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2c0e75e930fc72ced0725854c5e7a55566333f3f'
  fn: name()(string)
  is: LiqETH
  says: the token's name on chain, read through the proxy
  for:
  - name
  - what
- id: supply
  call: '0x2c0e75e930fc72ced0725854c5e7a55566333f3f'
  fn: totalSupply()(uint256)
  is: '89220064853922955389'
  says: 'the token has about 89.22 in supply: it is in use at this address'
  for:
  - what
  - whose
- id: paused
  call: '0x2c0e75e930fc72ced0725854c5e7a55566333f3f'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: permit-fn
  selector: '0xb6290431c286d1ab7eff1bd367bb713d06cd13ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation that runs behind the proxy has the EIP-2612 permit
  for:
  - what
- id: approve-fn
  selector: '0xb6290431c286d1ab7eff1bd367bb713d06cd13ca'
  fn: approve(address,uint256)
  says: the implementation that runs behind the proxy has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: typehash
  bytecode: '0xb6290431c286d1ab7eff1bd367bb713d06cd13ca'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the implementation code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: ec-allgas
  bytecode: '0xb6290431c286d1ab7eff1bd367bb713d06cd13ca'
  has: 60015afa
  says: the only recovery in the implementation forwards all gas
  for:
  - notes
- id: no-1271
  bytecode: '0xb6290431c286d1ab7eff1bd367bb713d06cd13ca'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb6290431c286d1ab7eff1bd367bb713d06cd13ca'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xabd33c381e598e19049ec122ecb78ca56fc59cfd'
  is: empty
  says: the key that signs the test permit has no code at the block
  for:
  - evidence-1
- id: permit-ok
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000002c0e75e930fc72ced0725854c5e7a55566333f3f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf000000000000000000000000abd33c381e598e19049ec122ecb78ca56fc59cfd000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000007b0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bfc7a7d6ec08949b9bfaebd27931e57abee0513f0211431211be391734ba9733754c24843cb5677e580e232483600b51478ddc80f2c8df130c7768c9e5c312dde000000000000000000000000000000000000000000000000000000000000000000000000000000002c0e75e930fc72ced0725854c5e7a55566333f3f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000abd33c381e598e19049ec122ecb78ca56fc59cfd000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d57000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007b'
  says: a fresh key's permit sets its 123 allowance through the proxy
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x2c0e75e930fc72ced0725854c5e7a55566333f3f'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000007b0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bfc7a7d6ec08949b9bfaebd27931e57abee0513f0211431211be391734ba9733754c24843cb5677e580e232483600b51478ddc80f2c8df130c7768c9e5c312dde'
  reverts_with: '0x4b800e46'
  says: the same signature naming another owner reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: mc-code
  code: '0xca11bde05977b3631167028862be2a173976ca11'
  is: contract
  says: the direct approve in the test is sent by a contract with code
  for:
  - evidence-2
- id: approve-ok
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001000000000000000000000000002c0e75e930fc72ced0725854c5e7a55566333f3f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000007b000000000000000000000000000000000000000000000000000000000000000000000000000000002c0e75e930fc72ced0725854c5e7a55566333f3f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007b'
  says: a contract's direct approve sets its own 123 allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder1
  call: '0x2c0e75e930fc72ced0725854c5e7a55566333f3f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98eff980c57c9d333340b3856481bf7b8698987c'
  is: '709469929956413516'
  says: an account without code holds about 0.709 of the token
  for:
  - whose
- id: holder1-code
  code: '0x98eff980c57c9d333340b3856481bf7b8698987c'
  is: empty
  says: the holder with 0.709 has no code at the block
  for:
  - whose
- id: holder2
  call: '0x2c0e75e930fc72ced0725854c5e7a55566333f3f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa96870ca54f53d9f558f00b97d4c6ecfa3d0eddc'
  is: '509098880193996387'
  says: another account without code holds about 0.509
  for:
  - whose
- id: top-holder
  call: '0x2c0e75e930fc72ced0725854c5e7a55566333f3f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda268adcb90c422c2102a5f713182a42a8b9ea0d'
  is: '87140060781076557714'
  says: the largest holder, a contract, holds about 87.14
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2c0e75e9, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: LiqETH (name LiqETH, symbol liqETH) is a 133-byte EIP-1967 proxy whose unverified
    12,558-byte implementation holds a standard EIP-2612 permit beside approve. The permit is live at the block:
    a fresh code-free key''s signature sets a 123 allowance through the proxy, and the same signature naming another
    owner reverts ERC2612InvalidSigner (0x4b800e46). Neither ERC-1271 selector is in the code, so an account with
    real code loses permit only; a direct approve call from a contract (Multicall3) sets its own allowance. The
    token is in use: total supply is 89.22 and the largest holder is a contract with 87.14, and it is not paused.
    The implementation is unverified, so the card is a candidate on bytecode evidence. The refuter agreed with no
    objection and re-ran the permit pair, the selectors, the approve from a contract and the supply itself. This
    proxy stands for 2 addresses with the same code; the card is this proxy alone, and no project is named because
    neither the chain nor verified source names the team.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the implementation behind the proxy holds the EIP-2612 Permit type hash and the permit selector, a fresh key's permit sets a 123 allowance through the proxy while another owner reverts ERC2612InvalidSigner, approve from a contract sets its own allowance, neither ERC-1271 selector is in the code, and the token is in use with 89.22 supply and not paused."
  claims: "30afc264d2d9e354ebd2bbb12d16814f0f8f9a92a0545fa89d8ae31d7ec14bae"
related: []
---

## What happens

The LiqETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works. The token is in use: about 89.22 in supply, and it is not paused.

## Evidence

- A fresh key's [permit](https://etherscan.io/address/0x2c0e75e930fc72ced0725854c5e7a55566333f3f#code) sets a 123 allowance through the proxy; naming another owner reverts with ERC2612InvalidSigner.
- [approve](https://etherscan.io/address/0x2c0e75e930fc72ced0725854c5e7a55566333f3f#code), called by a contract, sets its own 123 allowance with no signature, so code at the caller does not stop it.
- Neither ERC-1271 selector is in the [code](https://etherscan.io/address/0x2c0e75e930fc72ced0725854c5e7a55566333f3f#code), so a holder's account is never asked.

## Reviewer notes

### Mechanism

The proxy is 133 bytes and delegates to an unverified 12,558-byte implementation. Its dispatcher sends 0xd505accf to permit(address,address,uint256,uint256,uint8,bytes32,bytes32). The body reverts ERC2612ExpiredSignature (0x62791302) when the deadline has passed, takes and increments the owner's nonce in the ERC-7201 Nonces namespace (slot 0x5ab42ced), builds the EIP-2612 struct hash with the Permit type hash 0x6e71edae, hashes it with 0x1901 and the domain separator, and calls ecrecover with all gas (PUSH1 01, GAS, STATICCALL). A zero result reverts ECDSAInvalidSignature (0xf645eedf); a result other than the owner argument reverts ERC2612InvalidSigner (0x4b800e46). On success it stores the allowance of owner for spender and emits Approval. approve(address,uint256) runs the same routine with msg.sender as owner. The code holds one ecrecover, neither ERC-1271 selector, and no stored signer for permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither the final (1626ba7e) nor the legacy (20c13b0b) selector is in the code, so a holder's account is never asked.
- Ruled out: a fixed gas amount: the one ecrecover forwards all gas, and the family lists no replays, so nothing here fails by gas.
- Ruled out: the path closed: a fresh key without code signs a permit that the proxy accepts at the block.
- Ruled out: a signature another party holds and checks later: permit acts when submitted; the token stores no signature and checks none later.
- Ruled out: another signed function: the code holds one ecrecover, reached only from permit.
- Ruled out: an unused address: total supply is about 89.22, the largest holder is a contract with about 87.14, and the token is not paused.
- Ruled out: copies: two addresses run this code; this card is this proxy alone and the other copy is its own row.
- Ruled out: the implementation: unverified, 12,558 bytes; every read here goes through the proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
