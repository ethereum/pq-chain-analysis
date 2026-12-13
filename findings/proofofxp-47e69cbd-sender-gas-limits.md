---
id: proofofxp-47e69cbd-sender-gas-limits
format: 2
title: Proof of XP mints sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A mint sent with today's tight gas limit runs out of gas; a higher limit set by its sender fixes
  it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  name: ProofOfXP
  code: verified
  code_url: https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4540fd07c9c586577ddb52bffa9227337e1b7de5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4211
impact: liveness
action: Re-estimate the gas limit of mint calls under EIP-8151; a limit set with today's tight margin runs out of
  gas.
evidence_level: executed
checks:
- id: mint-sig
  source: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  file: src/ProofOfXP.sol
  line: 107
  has: if (ECDSA.tryRecoverCalldata(digest, signature) != authorizedSigner) revert InvalidSignature();
  says: mint requires the recovered address to equal the stored signer
  for:
  - evidence-2
  - what
- id: recipient
  source: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  file: src/ProofOfXP.sol
  line: 104
  has: if (msg.sender != to) revert RecipientOnly();
  says: only the recipient named in the claim can call mint
  for:
  - what
- id: closed-if-zero
  source: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  file: src/ProofOfXP.sol
  line: 102
  has: if (authorizedSigner == address(0)) revert MintingClosed();
  says: a zero signer closes minting
  for:
  - what
- id: all-gas
  source: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  file: lib/solady/src/utils/ECDSA.sol
  line: 223
  has: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
  says: the recovery forwards all remaining gas to the precompile
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  fn: signer()(address)
  is: '0x951a5f16faf170de675c4c9e350b1b4b4c4eb215'
  says: the issuer key is set at the block, so minting is open
  for:
  - what
- id: tx-ok
  tx: '0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41'
  to: '0x47e69cbd049c4aa1bbeb74123737b91de95b238b'
  ok: true
  says: the mint called this contract directly and succeeded
  for:
  - evidence-1
- id: replay-today
  replay: '0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41'
  run: today
  ok: true
  says: the replay at today's prices reproduces the successful mint
  for:
  - evidence-1
  - justification
  - what
- id: replay-fails
  replay: '0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41'
  run: eip8151
  ok: false
  says: under EIP-8151 the same mint with the same gas limit runs out of gas
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47e69cbd-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: 0x47e69cbd is ProofOfXP: mint checks an ECDSA voucher from a stored signer that has no code. Real
    mint 0x76c4…ec41 was sent with 106,469 gas and runs out under EIP-8151 at that limit (105,468 used today); recovery
    forwards all remaining gas, and another mint passes under EIP-8151 at 108,640, so a higher sender limit fixes
    it. PQ-18, LOW kept, candidate: no more-gas replay of that transaction is recorded. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Tight-limit mint failing under EIP-8151 fits PQ-18: source confirms ECDSA check forwarding all gas (ECDSA.sol:223), node confirms signer set and tx 0x76c4 ok; replays as stated"
  claims: "d6e8f8fa3c4dbe4eb40de8fb69c2a4b9ef0b4b87bacb172ebf1ebb0740e0a8d3"
related: []
---

## What happens

Proof of XP mints a token to its caller when the caller presents a claim signed by the issuer key the contract stores; at this block that key is set, so minting is open. Under EIP-8151 the signature check costs more, and a real mint sent with a tight gas limit runs out of gas.

## Evidence

- [A real mint](https://etherscan.io/tx/0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41) succeeds today and runs out of gas when replayed under EIP-8151 with the same gas limit.
- [mint](https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code) checks the issuer's signature with ECDSA, and the recovery gets all the remaining gas.

## Reviewer notes

### Mechanism

mint (ProofOfXP.sol lines 93-124) reads the stored signer (zero closes minting, line 102), requires msg.sender == to (line 104), builds the EIP-712 digest and requires ECDSA.tryRecoverCalldata(digest, signature) to equal the signer (line 107). Solady's tryRecoverCalldata calls the precompile with staticcall(gas(), 1, ...) (ECDSA.sol line 223), so no gas amount is fixed in the code. Transaction 0x76c4...ec41 (block 26,421,699) is a direct mint by its recipient with a gas limit of 106,469; it used 105,468, leaving 1,001 gas. The study's replay under EIP-8151 runs out of gas at the limit. Another mint, 0x58c9...4ec5, used 105,540 today and 108,640 under EIP-8151 and passes, so the failure comes from the sender's limit, not the contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas (ECDSA.sol line 223), so this is not a fixed-gas finding.
- Ruled out: the path being closed: signer() is a nonzero address at the block, and only setSigner(0) by the owner closes minting (lines 83-86, 102).
- Ruled out: the failure being the contract's: replay 0x58c9...4ec5 of the same function passes under EIP-8151 with 108,640 gas used.
- Ruled out: a migration notice beside this one: the stored signer 0x951a5f16...b215 (no code, nonce 0) is replaceable by the owner 0x4540fd07...7de5 through setSigner; that is a separate rotate-signer notice for the reader to link.
- Ruled out: value at stake: the address holds no ETH or priced tokens; the minted tokens are soulbound.

### Questions

- No replay with more gas is recorded for 0x76c4...ec41; that a higher gas limit lets it pass rests on the recovery forwarding all remaining gas (ECDSA.sol line 223) and on 0x58c9...4ec5 passing with 108,640 gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
