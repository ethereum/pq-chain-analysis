---
id: aspnpcxweth-5657cede-signed-shortcut-lost
format: 2
title: aspNPCxWETH holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; a direct approve
  call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  name: aspNPCxWETH
  code: bytecode
  code_url: https://etherscan.io/address/0x5657cedeffdf55663b5ca43036f69cca493d3432#code
  copies: 18
  family: 27b588142257a6955a6e11c3992e4ff4
  upgradeable: 'no'
  admin: '0x88eafe23769a4fc2bbf52e77767c3693e6acfbd5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: name()(string)
  is: Auto Compounding LP for NPCxWETH
  says: the vault's name on chain is Auto Compounding LP for NPCxWETH
  for:
  - notes
- id: symbol
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: symbol()(string)
  is: aspNPCxWETH
  says: the vault's symbol is aspNPCxWETH
  for:
  - name
- id: asset
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: asset()(address)
  is: '0x07e79238b774f844243c62eb12a2cad8720ad950'
  says: the vault's underlying token is this address
  for:
  - what
- id: asset-symbol
  call: '0x07e79238b774f844243c62eb12a2cad8720ad950'
  fn: symbol()(string)
  is: spNPCxWETH
  says: the underlying token is the staked NPCxWETH LP token
  for:
  - evidence-3
  - what
- id: asset-balance
  call: '0x07e79238b774f844243c62eb12a2cad8720ad950'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  is: '37047213483322182'
  says: the vault holds 0.037 of the staked LP token
  for:
  - evidence-3
  - whose
- id: total-supply
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: totalSupply()(uint256)
  is: '24916922552306174'
  says: 0.025 vault shares are outstanding
  for:
  - evidence-3
  - what
  - whose
- id: owner-shares
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88eafe23769a4fc2bbf52e77767c3693e6acfbd5'
  is: 0
  says: the vault's owner holds none of its shares
  for:
  - whose
- id: sel-permit
  selector: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-ok
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  data: '0xd505accf00000000000000000000000054623a3f8f4c51fef96525846de00d878999055b000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bc5f14df021aca5d736e1f73589d1fec9ae846f1b3d614e1a843db55dca9d888e5f1eaa7b1f84fb00e99a25a4dd644143f371c09a19035346c460e4e5c54fd4c3'
  is: 0x
  says: a fresh key's permit signature at nonce 0 is accepted at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bc5f14df021aca5d736e1f73589d1fec9ae846f1b3d614e1a843db55dca9d888e5f1eaa7b1f84fb00e99a25a4dd644143f371c09a19035346c460e4e5c54fd4c3'
  reverts_with: '0x4b800e46'
  says: 'the same signature with another owner argument reverts: the recovered address must be the named holder'
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0x54623a3f8f4c51fef96525846de00d878999055b'
  is: true
  says: a direct approve call from a fresh account succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: nonces(address)(uint256)
  args:
  - '0x54623a3f8f4c51fef96525846de00d878999055b'
  is: 0
  says: the fresh signer's permit nonce is 0 at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: gas-forward
  bytecode: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to the precompile with all remaining gas, not a fixed amount
  for:
  - notes
- id: code
  code: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  is: contract
  bytes: 17072
  says: the address runs its own 17,072 bytes of code, not a proxy
  for:
  - notes
- id: owner
  call: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: owner()(address)
  is: '0x88eafe23769a4fc2bbf52e77767c3693e6acfbd5'
  says: the owner is this address
  for:
  - notes
- id: no-pause
  selector: '0x5657cedeffdf55663b5ca43036f69cca493d3432'
  fn: paused()
  absent: true
  says: the code has no pause function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5657cede-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: this ERC-4626 vault (aspNPCxWETH) takes a staked NPCxWETH LP token and issues
    shares, and its only signed shortcut is a standard EIP-2612 permit over those shares, beside approve, which
    writes the same allowance for the caller. The permit is live at the block: a fresh code-free key''s signature
    at nonce 0 is accepted, the same signature naming another holder reverts ERC2612InvalidSigner, and the domain
    separator is recomputed from the chain id. The recovery is a staticcall forwarding all gas, so a sender''s gas
    limit does not matter, and the 17,072-byte code has neither ERC-1271 selector, so no signature-validation escape.
    An account with real code loses permit only; a direct approve call still works from an EOA and from a contract
    (Multicall3), and an EIP-7702 delegation keeps permit working. The vault is in use and dormant: it holds 0.037
    spNPCxWETH, its only shareholder is the Peapods pod pfWETH-7 with 0.0249 shares, maxDeposit is open and there
    is no pause. Both refuters agreed with no objection; the second re-ran all 26 checks and recomputed the digest
    itself. The code is unverified, so the card is a candidate on bytecode evidence. This address stands for 18
    with the same code; the card is this address alone.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the vault's permit (selector 0xd505accf) accepts a fresh key's EIP-712 signature at nonce 0 and rejects the same signature with another owner (ERC2612InvalidSigner), approve (0x095ea7b3) writes the caller's own allowance, neither ERC-1271 selector is in the 17,072-byte runtime, and the vault is in use with 0.037 spNPCxWETH against 0.025 shares."
  claims: "6053e0acdb8459df3253a0462a8ebcb436ed830b356c5f1f3513e6176a157cc0"
related: []
---

## What happens

The vault takes a staked NPCxWETH LP token and issues shares. A holder can approve another address to spend those shares by ECDSA-signed permit instead of a transaction. An account with real code loses permit; a direct approve call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x5657cedeffdf55663b5ca43036f69cca493d3432#code) recovers the signer with ECDSA over the standard permit digest and requires it to be the named holder; a simulated permit from a fresh key succeeds.
- [approve](https://etherscan.io/address/0x5657cedeffdf55663b5ca43036f69cca493d3432#code) sets the same allowance for the caller without a signature; a simulated call from a fresh account succeeds.
- [totalAssets](https://etherscan.io/address/0x5657cedeffdf55663b5ca43036f69cca493d3432#code) reports 0.037 of the staked NPCxWETH LP token, which this vault holds; 0.025 shares are outstanding, so the vault is in use.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly and from calls. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) checks the deadline, reads the owner's nonce from slot 7 and increments it, builds the EIP-712 digest from PERMIT_TYPEHASH 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9 and the domain (name Auto Compounding LP for NPCxWETH, version 1, chain 1, this address), recovers the signer through the ecrecover precompile in a staticcall that forwards all remaining gas, and requires the recovered address to equal the owner argument; otherwise it reverts with ERC2612InvalidSigner. It then calls the internal _approve(owner, spender, value, true), which writes the allowance mapping at slot 1 and logs Approval. approve(spender, value) reaches the same _approve for msg.sender. A simulated permit signed by a fresh key at nonce 0 succeeds at the block; the same signature with another owner argument reverts. Under EIP-8151 ecrecover returns nothing for an account with real code, so its permit reverts; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: a fixed gas amount on the recovery: the precompile call is staticcall(gas(), 0x01, ...) in the code, so no constant budget makes it fail for everyone.
- Ruled out: an ERC-1271 or legacy isValidSignature path: neither selector is in the runtime code, so nothing asks an account with real code.
- Ruled out: a closed path: a permit signed by a fresh key at nonce 0 is accepted in a simulated call at the block, and the code has no pause function.
- Ruled out: an address not in use: the vault holds 0.037 of the staked NPCxWETH LP token, nearly all of its supply, and 0.025 shares are outstanding; its owner holds no shares. The dossier records no call in the 90 days before the block, so the vault is dormant but in use.
- Ruled out: another signed path: the only recovery site in the disassembly is the one permit uses; the other functions are ERC-4626 operations and owner settings.
- Ruled out: the row says 18 addresses run this code; each has its own code hash and its own state, and this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
