---
id: metasaurspunks-141ac2e8-rotate-signer-before-migrating
format: 2
title: MetasaursPunks whitelist mints stop if the signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x141ac2e83ae16a275275a00517aa380c75512850'
  name: MetasaursPunks
  code: bytecode
  code_url: https://etherscan.io/address/0x141ac2e83ae16a275275a00517aa380c75512850#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 107
impact: liveness
action: Replace the stored signer with setSigner before the signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x141ac2e83ae16a275275a00517aa380c75512850'
  fn: whitelistMint(uint256,uint256,bytes)
  says: the whitelist mint entry point is in the runtime code
  for:
  - what
- id: cmp
  bytecode: '0x141ac2e83ae16a275275a00517aa380c75512850'
  has: 6012546001600160a01b03166113643385856119c7565b6001600160a01b03161461138a57
  says: whitelistMint requires the address it recovers to equal the address in storage slot 18
  for:
  - evidence-1
  - justification
  - what
- id: ec
  bytecode: '0x141ac2e83ae16a275275a00517aa380c75512850'
  has: 60006001878787876040516000815260200160405260405161220b9493929190612823565b6020604051602081039080840390855afa
  says: the recovery is a static call to the precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x141ac2e83ae16a275275a00517aa380c75512850'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the hash is prefixed as an Ethereum signed message before recovery
  for:
  - what
- id: slot
  storage: '0x141ac2e83ae16a275275a00517aa380c75512850'
  slot: 18
  is: '0xd3c30cad88f5572c861e2e8244bec49223cf625a'
  says: the signer kept in storage slot 18 is 0xd3c30cad88f5572c861e2e8244bec49223cf625a
  for:
  - evidence-1
- id: signer-eoa
  code: '0xd3c30cad88f5572c861e2e8244bec49223cf625a'
  is: empty
  says: the signer account holds no code
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xd3c30cad88f5572c861e2e8244bec49223cf625a'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: tx
  tx: '0xf679eb00ca711dc6242a81cfd4cafde6267a1b38e4d68c61c05236d5abf147a3'
  to: '0x141ac2e83ae16a275275a00517aa380c75512850'
  ok: true
  says: a transaction to this contract succeeded in 2021
  for:
  - evidence-2
- id: sig-ok
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  fn: whitelistMint(uint256,uint256,bytes)()
  args:
  - 1
  - 1
  - '0x963417363dd152b4e608ea2b727faac278a43884ad0dc1f2f37133ec415c7e3e1e963b01f5d6d2be532e0a00460d1311b7c3202fa78eb293209c96218ed3cad81c'
  from: '0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284'
  at: 13814994
  reverts_with: Ether values is not correct
  says: the 2021 signature passes the signer check at block 13,814,994 and the call stops at the price check
  for:
  - evidence-2
  - what
- id: sig-other
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  fn: whitelistMint(uint256,uint256,bytes)()
  args:
  - 1
  - 1
  - '0x963417363dd152b4e608ea2b727faac278a43884ad0dc1f2f37133ec415c7e3e1e963b01f5d6d2be532e0a00460d1311b7c3202fa78eb293209c96218ed3cad81c'
  from: '0x1111111111111111111111111111111111111111'
  at: 13814994
  reverts_with: Invalid Signature
  says: the same signature is refused from another caller at that block
  for:
  - evidence-2
  - what
- id: pause
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  fn: pausedWhitelist()(bool)
  is: true
  says: the whitelist pause flag is set
  for:
  - what
- id: pause-gate
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  fn: whitelistMint(uint256,uint256,bytes)()
  args:
  - 1
  - 1
  - 0x
  reverts_with: Whitelist Paused
  says: whitelistMint refuses every caller while the flag is set
  for:
  - what
- id: pause-read
  bytecode: '0x141ac2e83ae16a275275a00517aa380c75512850'
  has: 600e54909150610100900460ff1615
  says: whitelistMint reads bits 8-15 of slot 14 as the whitelist pause flag
  for:
  - what
- id: unpause
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  data: '0x57ae51fb0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284'
  is: 0x
  says: the owner can call setPausedWhitelist(false) without a revert
  for:
  - what
- id: unpause-write
  bytecode: '0x141ac2e83ae16a275275a00517aa380c75512850'
  has: 600e80549115156101000261ff0019909216919091179055
  says: setPausedWhitelist writes bits 8-15 of slot 14, the byte whitelistMint reads
  for:
  - what
- id: rotate
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  data: '0x6c19e7830000000000000000000000002222222222222222222222222222222222222222'
  from: '0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284'
  is: 0x
  says: the owner can call setSigner without a revert
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-no
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  data: '0x6c19e7830000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner cannot replace the signer
  for:
  - action
  - evidence-3
  - justification
- id: signer-write
  bytecode: '0x141ac2e83ae16a275275a00517aa380c75512850'
  has: 601280546001600160a01b0319166001600160a01b0392909216919091179055
  says: setSigner writes the new address into slot 18
  for:
  - action
  - evidence-3
- id: owner
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  fn: owner()(address)
  is: '0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284'
  says: the owner is 0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284
  for:
  - what
- id: owner-eoa
  code: '0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284'
  is: empty
  says: the owner account holds no code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284'
  is: 529
  says: 'the owner account is live: it has sent 529 transactions'
  for:
  - action
- id: supply
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  fn: totalSupply()(uint256)
  is: 11117
  says: 11,117 NFTs are minted at the block
  for:
  - what
- id: cap
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  fn: MAX_SUPPLY()(uint256)
  is: 19999
  says: the supply cap is 19,999, leaving 8,882 to mint
  for:
  - what
- id: name
  call: '0x141ac2e83ae16a275275a00517aa380c75512850'
  fn: name()(string)
  is: MetasaursPunks
  says: the contract's name is MetasaursPunks
  for:
  - name
- id: no-1271
  bytecode: '0x141ac2e83ae16a275275a00517aa380c75512850'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent, so a signer contract is never asked
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x141ac2e83ae16a275275a00517aa380c75512850'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-141ac2e8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetasaursPunks (unverified, bytecode evidence): whitelistMint recovers with ECDSA given all gas
    and requires the result to equal the key in slot 18, which only the owner''s setSigner writes (owner a live
    EOA, nonce 529); no ERC-1271 path. A signer that moves its own account to real code stops whitelist mints until
    the key is replaced: re-rated LOW to INFORMATIONAL (migration notice, PQ-17), a candidate on bytecode. Path
    dormant at the block (whitelist paused, owner can unpause, 8,882 of 19,999 left). The signer key has never sent
    a transaction, so who holds it is the card''s open question. Refuter agreed; no corrections. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: whitelistMint recovers via ECDSA.tryRecover (STATICCALL 0x01 with GAS) and requires the result to equal slot 18's key, setSigner owner-only (owner live, nonce 529); paused now, unpausable, 8,882 left"
  claims: "90777655b5cd324c85b9d5c46c2af793417e7b06cf7b1a6337c265d70ea26567"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok: whitelistMint requires the recovery to equal slot 18, the 2021 signature passes from its sender and fails from another, and the owner-set pause flag states the dormant path."
  claims: "90777655b5cd324c85b9d5c46c2af793417e7b06cf7b1a6337c265d70ea26567"
related: []
---

## What happens

Whitelist mints need a signature from the stored key and reject any other address. The path is dormant: minting is paused, the owner can unpause it, and 8,882 NFTs remain. If the signer's account takes real code before the owner replaces it, whitelist mints revert; a delegation keeps working.

## Evidence

- [The runtime code](https://etherscan.io/address/0x141ac2e83ae16a275275a00517aa380c75512850#code) recovers an address from the signature and requires it to equal the signer in storage slot 18, 0xd3c30cad88f5572c861e2e8244bec49223cf625a.
- [This 2021 call](https://etherscan.io/tx/0xf679eb00ca711dc6242a81cfd4cafde6267a1b38e4d68c61c05236d5abf147a3) to the contract succeeded; the same signature passes the signer check from its sender and is refused from another address.
- [The signer account](https://etherscan.io/address/0xd3c30cad88f5572c861e2e8244bec49223cf625a) holds no code; only the owner can replace it with setSigner.

## Reviewer notes

### Mechanism

whitelistMint (0xec596b72, body 0x12cc) requires bits 8-15 of slot 14, the whitelist pause flag, to be zero (0x12d7), the amount to be at most 30 (0x1302) and totalSupply + amount to be at most 19,999 (0x1323). At 0x134e it loads slot 18 and passes the caller and the signature to the routine at 0x19c7; at 0x1364-0x136e it requires the returned address to equal slot 18, else 'Invalid Signature'. 0x19c7 hashes keccak256(abi.encode(msg.sender)) (0x2783 encodes one address; the cited 2021 signature recovers to slot 18 from that hash under the standard prefix), 0x1c10 prefixes it as an Ethereum signed message (constant at 0x2752), and 0x1c40 calls ECDSA.tryRecover, which STATICCALLs the precompile at 0x01 with GAS (0x221c). setSigner (0x6c19e783, body 0x0c1d) requires owner() and a nonzero address and writes slot 18 (0x0c83). setPausedWhitelist (0x57ae51fb, body 0x0b86) writes byte 1 of slot 14 (0x0bc6). At the block slot 18 is 0xd3c30cad88f5572c861e2e8244bec49223cf625a (no code, nonce 0), the owner is 0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284 (no code, nonce 529), pausedWhitelist is true and totalSupply is 11,117 of 19,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and the code never calls the signer's account, so a signer contract is never asked through its own code.
- Ruled out: Not a fixed-gas path: the one STATICCALL to the precompile at 0x01 is preceded by GAS, so the recovery gets all remaining gas.
- Ruled out: Not closed for good: whitelist minting is paused at the block, but the owner can call setPausedWhitelist(false) without a revert, that function writes the byte whitelistMint reads, and 8,882 NFTs remain under the 19,999 cap.
- Ruled out: The signature is bound to the caller: the 2021 signature is accepted from its sender and refused with 'Invalid Signature' from another address at the same block.
- Ruled out: No direct call does the same act: whitelistMint always recovers and compares before minting; the public mint(uint256) is a separate sale path with its own pause and price.
- Ruled out: Nothing re-checks this signature later: it is checked in the mint transaction itself.
- Ruled out: No replay to cite: this code family has no replays and no recent transaction calls whitelistMint (the path is paused), so the card stays a candidate on bytecode.

### Questions

- Who holds the signer key at 0xd3c30cad88f5572c861e2e8244bec49223cf625a? The account has never sent a transaction (nonce 0) and holds no ETH, so the chain does not show it; only the owner 0x9ab7d6360cd6e2c1e1dd6bd25b693d3173f3d284 can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
