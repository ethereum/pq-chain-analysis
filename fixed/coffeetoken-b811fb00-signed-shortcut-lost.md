---
id: coffeetoken-b811fb00-signed-shortcut-lost
format: 2
title: CoffeeToken signed transfers stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Signed transfers stop for holders whose accounts take real code; direct transfers still move their
  tokens.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  name: CoffeeToken
  code: bytecode
  code_url: https://etherscan.io/address/0xb811fb00d0c2c83838a28e33aeccb664d3847c9f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2310
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call transfer directly instead of signing a delegated
  transfer.
evidence_level: bytecode
checks:
- id: name
  call: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  fn: name()(string)
  args: []
  is: CoffeeToken
  says: the token names itself CoffeeToken on chain
  for:
  - name
- id: sel-dt
  selector: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  fn: delegatedTransfer(bytes,bytes)
  says: the code has a delegatedTransfer(bytes,bytes) entry point
  for:
  - evidence-1
  - what
- id: sel-transfer
  selector: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  fn: transfer(address,uint256)
  says: the code has a direct transfer(address,uint256) entry point
  for:
  - action
  - what
- id: recover
  bytecode: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  has: 6000865af1158015610792573d6000803e3d6000fd5b5050604051601f190151955050600160a060020a03851615156107b457600080fd
  says: delegatedTransfer calls the ecrecover precompile with all remaining gas and reverts when the recovered address
    is zero
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  bytecode: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  has: 600160a060020a038516600090815260056020526040902054841461081a57600080fd
  says: the recovered signer's stored nonce (slot 5) must equal the nonce in the signed data
  for:
  - evidence-1
- id: debit
  bytecode: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  has: 600160a060020a03851660009081526004602052604090205483111561083f57600080fd
  says: the recovered signer's balance (slot 4) must cover the signed amount, which is then debited from the signer
  for:
  - evidence-1
  - justification
  - what
- id: direct
  bytecode: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  has: 5b3360009081526004602052604081205482111561098357600080fd
  says: transfer checks and debits the caller's own balance (slot 4) and takes no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - notes
- id: tx
  tx: '0x159ddc16e41691b1616b076714a583a27fc35929ef62de4d8727a0c1da3fbdeb'
  to: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  ok: true
  says: a delegatedTransfer call to this contract succeeded
  for:
  - evidence-2
  - what
- id: owner-withdraw
  bytecode: '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  has: 5b3373a600bba7f5d7eabadecee8d95b1a830c59a42e431461064057600080fd
  says: withdraw, the only function that sends ETH out, requires the caller to be the constant owner 0xa600bba7f5d7eabadecee8d95b1a830c59a42e43
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb811fb00d0c2c83838a28e33aeccb664d3847c9f'
  is: '1280000000000000000'
  says: the contract holds 1.28 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b811fb00, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: an INFORMATIONAL migration notice, not LOW. Nothing breaks unless the
    key holder moves its own account to code.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode shows ecrecover with signer nonce and balance checks in delegatedTransfer and a caller-debit transfer; cited tx succeeded"
  claims: "de830964eef6dd9b13f490cceb734a23473245b90bd3d90890386c45ae102605"
related: []
---

## What happens

CoffeeToken lets a holder move tokens by a direct transfer, or by a signed message that anyone can submit through delegatedTransfer. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working, and direct transfers stay open.

## Evidence

- [delegatedTransfer](https://etherscan.io/address/0xb811fb00d0c2c83838a28e33aeccb664d3847c9f#code) recovers the signer with ECDSA, checks its nonce and balance, and moves its tokens.
- A [delegated transfer](https://etherscan.io/tx/0x159ddc16e41691b1616b076714a583a27fc35929ef62de4d8727a0c1da3fbdeb) that a relayer sent for the signer succeeded.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. delegatedTransfer(bytes data, bytes sig) takes r, s and v from sig, hashes data with keccak256 (no prefix) and calls precompile 1 with all remaining gas; it reverts when the recovered address is zero. From data it reads a nonce, an amount, a recipient and a token address; it requires the token address to be this contract, the recipient to be non-zero, nonceOf[signer] to equal the nonce and balanceOf[signer] to cover the amount, then increments the nonce, debits the signer and credits the recipient (slot 4 balances, slot 5 nonces). transfer(address,uint256) debits the caller with no signature; approve and transferFrom are also present. ETH comes in through mint() and the fallback (10,000 tokens per wei-unit of ETH to the caller) and leaves only through withdraw(uint256), which requires the caller to be the constant owner 0xa600bba7f5d7eabadecee8d95b1a830c59a42e43 and sends with a 2,300-gas transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the code has no isValidSignature(bytes32,bytes) selector, so a signer with real code is not asked another way.
- Ruled out: A gas amount fixed in code: the recovery call forwards all remaining gas (GAS CALL), so EIP-8151's higher price breaks nothing with nobody migrating.
- Ruled out: A rated finding: the signer is the holder of the debited tokens, who keeps the direct transfer; no other party holds a signature it relies on later.
- Ruled out: Upgrade path: the scaffold reads no proxy and no admin, and the code has no delegatecall.
- Ruled out: The owner's withdraw uses a 2,300-gas transfer to a constant owner (an EOA with nonce 3 at the block); that is not an effect of EIP-8151 and is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
