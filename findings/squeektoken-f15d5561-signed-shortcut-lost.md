---
id: squeektoken-f15d5561-signed-shortcut-lost
format: 2
title: SQK holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  name: SqueekToken
  code: verified
  code_url: https://etherscan.io/address/0xf15d5561527e559f56bb2c7d8a61269ac55723ba#code
  copies: 3
  family: 8e389f5c41962b1b2b02a165ba619779
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-oz
  bytecode: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bd824d6ad64a0e35f616c951886c5720c532b0c6fd6fcafd86744a64c6a13bd71585d99642d1585563a2d2741fec6d80a04bd6d7478dc8cabd9b0afb866ab8088'
  reverts_with: '0x4b800e46000000000000000000000000c4a210b95a9342b2099b75650593e1c91d9707030000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers the signer and reverts with ERC2612InvalidSigner(recovered, owner) when it is not the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: any holder can set its allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
  - whose
- id: symbol
  call: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  fn: symbol()(string)
  is: SQK
  says: the token's symbol is SQK
  for:
  - what
- id: src-name
  source: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  file: src/SqueekToken.sol
  line: 73
  has: contract SqueekToken is
  says: the verified source names the contract
  for:
  - name
  - what
- id: src-permit
  source: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  file: ERC20Permit.sol
  lines:
  - 59
  - 60
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with OpenZeppelin ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0xf15d5561527e559f56bb2c7d8a61269ac55723ba'
  file: ERC20.sol
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f15d5561, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Blockscout verified this code on 2026-12-11 (bytecode-db match), after the first reading from
    bytecode: the card now names the contract and cites the verified OpenZeppelin ERC20Permit lines (ECDSA.recover,
    signer must equal owner) and ERC20 approve. Substance unchanged: no ERC-1271 selector in either form, approve
    stays direct. Migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed
    with the first text; the change only adds the verified source.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts ERC2612InvalidSigner unless recovered == owner (ERC20Permit.sol:59-60, eth_call at block); approve direct (ERC20.sol:120-122); 1626ba7e, 0b135d3f, 20c13b0b absent"
  claims: "69ebf1b31688e37642bdcb221a51ccebdbb5f54f06829c742a7d1951f90e62c3"
related: []
---

## What happens

The SQK token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit accepts a signature only if the recovered address is the holder; a holder whose account takes real code can no longer use it, while an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf15d5561527e559f56bb2c7d8a61269ac55723ba#code) reverts with the recovered signer when it is not the holder; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0xf15d5561527e559f56bb2c7d8a61269ac55723ba#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is verified on Blockscout as SqueekToken. Its dispatcher holds permit (0xd505accf), nonces, eip712Domain and approve. permit builds an EIP-712 digest, calls the ecrecover precompile with all remaining gas (STATICCALL at 0x2b49, GAS before it), and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address differs from the owner argument: a permit for 0x1111... signed by key 1 reverts with 0x4b800e46 carrying the recovered 0xc4a2... and the owner. approve(address,uint256) called from any address returns true. No isValidSignature selector (0x1626ba7e, its shifted form 0x0b135d3f, or legacy 0x20c13b0b) is in the code, so a holder with real code is never asked. Under EIP-8151 the recovery returns nothing for such an account and permit reverts; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: none of 1626ba7e, 0b135d3f, 20c13b0b is in the code.
- Ruled out: a fixed gas amount: the recovery STATICCALL takes GAS, so it forwards all remaining gas.
- Ruled out: another signed function: the dispatcher has no delegateBySig (0x5c19a95c absent from the code) and the code holds one recovery call.
- Ruled out: an unused address: totalSupply is 1e26 at the block.
- Ruled out: copies: this address's code differs from the verified SqueekToken at 0x19e3df30 (other family); the other copies of this family are not named in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
