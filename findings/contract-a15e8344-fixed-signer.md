---
id: contract-a15e8344-fixed-signer
format: 2
title: Party depositors lose their NFT purchase if the fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: If the fixed signer's account takes real code, the caller loses the buy; they cannot make it vouch or
  replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  code: bytecode
  code_url: https://etherscan.io/address/0xa15e8344b0815298bae7f870a0ccc077ab22813c#code
  proxy_of: '0x36ff0c3c161de6f664b4fca9149942e733f50ec7'
  copies: 1
  upgradeable: 'no'
  admin: '0xccab4577f1c989228735a34eefc8c9f2df5c354c'
value:
  usd: 794
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code (an EIP-7702 delegation still works) until the party buys its
  NFT; depositors can withdraw now.
evidence_level: bytecode
checks:
- id: proxy-slot
  storage: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  slot: '0x0'
  is: '0x00000000000000000000000036ff0c3c161de6f664b4fca9149942e733f50ec7'
  says: slot 0 of the proxy holds implementation 0x36ff0c3c
  for:
  - evidence-1
  - proxy_of
  - what
- id: proxy-code
  code: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  is: contract
  bytes: 172
  says: the proxy is 172 bytes of contract code
  for:
  - evidence-1
- id: delegatecall
  bytecode: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  has: 5af43d6000803e
  says: the proxy delegates calls to the implementation
  for:
  - what
- id: no-sstore
  bytecode: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  has: '55'
  absent: true
  says: the proxy bytecode has no SSTORE opcode
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  fn: upgradeTo(address)
  absent: true
  says: the proxy has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the proxy has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-1271
  selector: '0x36ff0c3c161de6f664b4fca9149942e733f50ec7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - what
- id: signer-constant
  bytecode: '0x36ff0c3c161de6f664b4fca9149942e733f50ec7'
  has: ccab4577f1c989228735a34eefc8c9f2df5c354c
  says: the implementation bytecode embeds the fixed signer 0xccab4577; no direct call replaces it
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: ecrecover
  bytecode: '0x36ff0c3c161de6f664b4fca9149942e733f50ec7'
  has: 6020604051602081039080840390855afa15
  says: the implementation calls the ecrecover precompile and checks its answer
  for:
  - justification
  - what
- id: signer-getter
  call: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  data: '0x3e47158c'
  is: '0x000000000000000000000000ccab4577f1c989228735a34eefc8c9f2df5c354c'
  says: the 0x3e47158c getter returns the constant signer 0xccab4577
  for:
  - action
  - admin
  - what
- id: admin-setter
  call: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  data: '0x56de96db0000000000000000000000000000000000000000000000000000000000000004'
  from: '0xccab4577f1c989228735a34eefc8c9f2df5c354c'
  is: 0x
  says: the constant signer can call the admin setter 0x56de96db
  for:
  - admin
- id: buy-check
  call: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  data: '0x49fb1f1a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Unauthorized! Signatures don't match.
  says: 0x49fb1f1a rejects a signature that does not recover to the fixed signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nft
  call: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  data: '0xac513fb8'
  is: '0x00000000000000000000000097597002980134bea46250aa0510c9b90d87a58700000000000000000000000000000000000000000000000000000000000000f7'
  says: the party targets NFT 247 of 0x97597002
  for:
  - what
- id: state
  call: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  data: '0x1865c57d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the party state is 0 at the block
  for:
  - evidence-2
  - what
  - whose
- id: supply
  call: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  data: '0x18160ddd'
  is: '0x0000000000000000000000000000000000000000000000000000000000001130'
  says: 4,400 party tokens exist at the block
  for:
  - evidence-2
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  is: '440000000000000000'
  says: the contract holds 0.44 ETH at the block
  for:
  - evidence-2
  - what
  - whose
- id: deposit-string
  bytecode: '0x36ff0c3c161de6f664b4fca9149942e733f50ec7'
  has: 6465706f7369742072656a6563746564
  says: the implementation has the deposit function's 'deposit rejected' message
  for:
  - whose
- id: redeem
  call: '0xa15e8344b0815298bae7f870a0ccc077ab22813c'
  data: '0x42966c680000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa15e8344b0815298bae7f870a0ccc077ab22813c':
      stateDiff:
        '0x797464dbf411727de94027e1fdf88bb523a37123d715877a38fefe312b70e15a': '0x0000000000000000000000000000000000000000000000000000000000000064'
  is: 0x
  says: with 100 tokens set for a test holder, the unsigned burn call 0x42966c68 pays their ETH share
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a15e8344, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified 172-byte proxy 0xa15e8344 delegates through slot 0 to implementation 0x36ff0c3c, which
    runs a fundraising party for NFT 247 of 0x97597002. Its buy call 0x49fb1f1a recovers ECDSA signers through ecrecover
    and requires each to equal the constant key 0xccab4577 (no setter; the proxy has no upgrade selector or SSTORE;
    no ERC-1271 selector); passing buys the NFT with the pooled ETH. PQ-17 INFORMATIONAL migration notice, unfixed:
    third-party: the caller supplies the signature, the signer is a constant third-party key, and the code never
    asks the signer''s account to vouch. Impact liveness, not funds-locked: state is 0 and 4,400 tokens exist; the
    unsigned 0x42966c68 burns a holder''s tokens and pays their share of the 0.44 ETH (call with a balance override
    succeeds), so depositors can recover their ETH. The census note said depositors lose if the signer takes code;
    corrected to liveness because the withdrawal path is open. Reader correction after the refuter agreed: What
    happens now says the caller supplies the signature and the fixed key''s account is never asked, making unfixed:
    third-party explicit; checks unchanged. Draft written by the reader session (subagent quota unavailable); refuter
    r-a15e8344 agreed with no objection.'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the proxy delegates to 0x36ff0c3c, its 0x49fb1f1a buy needs the constant ECDSA signer, and the unsigned 0x42966c68 lets depositors withdraw; PQ-17 fits and no duplicate."
  claims: "6da8e17fc0ba8e2b6ca295003b79300bec27dbd7e0a8f4cc666a1131141a9447"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fixed signer is a bytecode constant with no setter; the caller sends the buy and loses it, while the signer does not and no direct call replaces the key."
  claims: "64c9ad46233cfc3fab907567036035d120a0724c78bbdf2e0b57e326cf3003e6"
related: []
---

## What happens

This proxy runs a party buying NFT 247. Buy call 0x49fb1f1a needs a caller's ECDSA signature from fixed key 0xccab4577, never asking its account. If the key takes real code, the caller loses the buy; the key does not, and no direct call replaces it. Depositors can still burn tokens for their share.

## Evidence

- [The proxy](https://etherscan.io/address/0xa15e8344b0815298bae7f870a0ccc077ab22813c#code) delegates to 0x36ff0c3c, whose bytecode embeds signer 0xccab4577 and whose 0x49fb1f1a call rejects other signatures.
- [The contract](https://etherscan.io/address/0xa15e8344b0815298bae7f870a0ccc077ab22813c#code) holds 0.44 ETH with 4,400 tokens issued and state 0; 0x42966c68 lets a holder burn tokens for their ETH share.

## Reviewer notes

### Mechanism

The 172-byte proxy at 0xa15e8344 reads its implementation from storage slot 0 (0x36ff0c3c) and DELEGATECALLs every call to it; it has no upgrade selector and no SSTORE. The implementation's 0x49fb1f1a body (0x0c7c) builds two hashes from the caller's arguments, recovers each signer through the ECDSA helper (0x2abe, ecrecover STATICCALL to 0x01 at 0x3233) and compares the result with the constant returned by 0x2ae5 (0xccab4577); a mismatch reverts with 'Unauthorized! Signatures don't match.'. Passing then CALLs an external target with the party's ETH. State slot 0x9c is 0, totalSupply slot 0x35 is 4,400, and the contract holds 0.44 ETH. The admin setters 0x56de96db and 0x61241c28 require msg.sender == 0xccab4577. The unsigned function 0x42966c68 (body 0xaec) checks the caller's token balance, burns the tokens through 0x25cc and sends the caller their share of the ETH balance at the stored rate (slot 0x97); a call with a state override giving a test address 100 tokens succeeds. Amended text: the caller submits the fixed signer's signature and loses the buy when the key's account takes real code; the key does not lose and the caller cannot make it vouch. The signer is a bytecode constant and the proxy has no upgrade, so no direct call replaces it: unfixed third-party. Depositors can still burn tokens for their ETH share.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no 0x1626ba7e selector; the signer's account is never asked.
- Ruled out: An upgrade or direct call replacing the signer: the proxy has no upgrade selector and no SSTORE; slot 0 holds the implementation and the signer is a bytecode constant.
- Ruled out: Locked funds: 0x42966c68 burns a holder's tokens and pays their ETH share without a signature (call with a balance override succeeds), so impact is liveness.
- Ruled out: A direct buy path without the signature: the only buy path 0x49fb1f1a requires the constant signer's ECDSA signature.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4942: unfixed third-party: the caller loses the buy and cannot make the constant signer vouch; no direct call replaces it.
