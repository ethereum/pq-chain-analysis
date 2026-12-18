---
id: contract-dbe8fdf8-fixed-signer
format: 2
title: Three fixed operator keys stop signing for this contract if they take real code
status: candidate
severity: INFORMATIONAL
justification: Works until one of three fixed keys takes real code; that key then stops counting until a new deployment.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727#code
  copies: 2
  family: 249416c8af1ae9bc5e61ca971b053644
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Before moving any of the three keys to real code, sign with the others or move this contract's work to a
  new deployment.
evidence_level: bytecode
checks:
- id: notproxy
  code: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  is: contract
  bytes: 12097
  says: the address runs its own 12,097-byte code, not a delegation
  for:
  - justification
  - what
- id: sel1271
  selector: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  fn: isValidSignature(bytes32,bytes)
  says: the code dispatches isValidSignature(bytes32,bytes), selector 0x1626ba7e
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  has: 60809135815282805260015afa50
  says: a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp1
  bytecode: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  has: 7f000000000000000000000000072c6b591f17c650beb0b9777588d3d0824ec09a168114918215
  says: the recovered address is compared with the constant key 0x072c6b59…
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp2
  bytecode: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  has: 7f000000000000000000000000dc63a9ec408a9422325121b43f933b17ed70274281168214
  says: then with the constant key 0xdc63a9ec…
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp3
  bytecode: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  has: 7f000000000000000000000000baf6a7c5c76dfce2df7d4bac9c68b15da962de341614
  says: then with the constant key 0xbaf6a7c5…
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  has: 7f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: on a match the function returns the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: sweep
  bytecode: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  has: 7f000000000000000000000000072c6b591f17c650beb0b9777588d3d0824ec09a163314159081611973575b81611946575b50611920575f80808047335af1
  says: a function open only to the keys (CALLER checked against them) sends the whole ETH balance to the caller
  for:
  - evidence-3
  - whose
- id: gate
  bytecode: '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  has: 337f000000000000000000000000dc63a9ec408a9422325121b43f933b17ed70274282161415
  says: the caller is also compared with the second key in the operator functions
  for:
  - evidence-3
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
  - whose
- id: k1code
  code: '0x072c6b591f17c650beb0b9777588d3d0824ec09a'
  is: empty
  says: the first key has no code
  for:
  - action
  - evidence-2
- id: k1nonce
  nonce: '0x072c6b591f17c650beb0b9777588d3d0824ec09a'
  min: 1700
  says: the first key has sent over 1,700 transactions
  for:
  - evidence-2
- id: k2code
  code: '0xdc63a9ec408a9422325121b43f933b17ed702742'
  is: empty
  says: the second key has no code
  for:
  - action
  - evidence-2
- id: k2nonce
  nonce: '0xdc63a9ec408a9422325121b43f933b17ed702742'
  min: 1700
  says: the second key has sent over 1,700 transactions
  for:
  - evidence-2
- id: k3code
  code: '0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34'
  is: empty
  says: the third key has no code
  for:
  - action
  - evidence-2
- id: k3nonce
  nonce: '0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34'
  min: 1700
  says: the third key has sent over 1,700 transactions
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-dbe8fdf8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17, INFORMATIONAL): three keys are constants in non-upgradeable code;
    their direct call only sweeps ETH, not what an approval allows; refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: cmp1-3, rec and magic settle the ERC-1271 path accepts only three code constants; notproxy and no admin leave no key replacement; keys codeless, nonces 1810/1774/1753"
  claims: "829868f9676557be0a0d41666789e4a033e35897ce77af6d48e0afac6b471ebc"
related: []
---

## What happens

This unverified contract answers ERC-1271 checks by recovering the signer with ECDSA and accepting only three keys fixed in its code. A key whose account takes real code stops counting there, and no function can replace it; an EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- Its [isValidSignature](https://etherscan.io/address/0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727#code) recovers the signer with the ecrecover precompile and returns the ERC-1271 value only for three addresses in the bytecode.
- The three [keys](https://etherscan.io/address/0x072c6b591f17c650beb0b9777588d3d0824ec09a) are accounts without code at the block, each with over 1,700 transactions sent.
- The same keys can call the [contract](https://etherscan.io/address/0xdbe8fdf8b10d24d02459bcc616c2670a44cfb727#code) directly: one function, open only to them, sends its whole ETH balance to the caller.

## Reviewer notes

### Mechanism

Unverified runtime code (12,097 bytes), read from the disassembly. Selector 0x1626ba7e (isValidSignature(bytes32,bytes)) jumps to 0x19ba: it takes a 65-byte or 64-byte (EIP-2098) signature, rejects a high s, and calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x1b6a). The recovered address is compared with three PUSH32 constants: 0x072c6b591f17c650beb0b9777588d3d0824ec09a (0x1a4d), 0xdc63a9ec408a9422325121b43f933b17ed702742 (0x1b04) and 0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34 (0x1ad8); on a match it returns 0x1626ba7e, else zero. The keys are constants in the code, not storage, and the code is not a proxy, so only a new deployment changes them. The same three constants gate the operator functions by CALLER (for example 0x20969d07 at 0x1865, which sends SELFBALANCE to the caller, and an arbitrary-call batch at 0x26c5). The code also names 1inch's router 0x111111125421ca6dc452d289314280a0f8842a65 as a constant. Under EIP-8151 a key whose account has real code recovers to nothing, so signatures by that key fail the ERC-1271 check; the other keys keep working, and every key keeps its direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (0x1b6a-0x1b6d), so nothing breaks at activation by itself.
- Ruled out: an ERC-1271 path for a key with code: the bytes 1626ba7e appear only in the dispatcher and the returned magic value; the code never asks a key's own code.
- Ruled out: the old claim of one key replaceable only by an upgrade: the code accepts three keys, and it is not a proxy (no DELEGATECALL, EIP-1967 slots empty), so the issue is a fixed signer.
- Ruled out: a signed shortcut beside a direct call: the keys can call the contract directly, but what the ERC-1271 answer authorises for a protocol that asks it (an order or permit made by this contract) has no direct counterpart I can show here, so the notice stays with the fixed keys.
- Ruled out: use: the scaffold reads no transactions to it in the 90 days to the block and its nonce is 1; the card says it holds no ETH. Copies of this code were not listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
