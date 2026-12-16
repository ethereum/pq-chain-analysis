---
id: sc-emv-nft-sft-ventas-gen-a22dfac8-rotate-signer-before-migrating
format: 2
title: Token-sale purchases stop once the signing bot account takes real code
status: candidate
severity: INFORMATIONAL
justification: It breaks when the bot account takes real code; the owner can store a new bot address before that
  happens.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  name: sc_emv_nft_sft_ventas_gen
  code: verified
  code_url: https://etherscan.io/address/0xa22dfac8a773b8bda538da17b447c17d3ff60226#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Store a replacement bot address with ponerClavePublicaDelBot before the bot account takes real code.
evidence_level: bytecode
checks:
- id: bot-slot
  storage: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  slot: '9'
  is: '0x0000000000000000000000002855b9f242d28bd77b1a18614892eaa6a1ccd035'
  says: the trusted signer is one stored address (the bot address the signature helper reads)
  for:
  - evidence-1
  - evidence-2
  - what
- id: bot-account
  code: '0x2855b9f242d28bd77b1a18614892eaa6a1ccd035'
  is: empty
  says: the bot key's account holds no code today
  for:
  - notes
- id: owner-slot
  storage: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  slot: '1'
  is: '0x000000000000000000000000a3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  says: the owner that can call the setters
  for:
  - notes
- id: owner-account
  code: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  is: empty
  says: the owner is an externally owned account and can act
  for:
  - notes
- id: paused-slot
  storage: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  slot: '2'
  is: '0x0000000000000000000000010000000000000000000000000000000000000000'
  says: the packed slot holds the pause flag set (high byte) and no pending owner (low bits zero); the purchase
    entry reverts while it is set
  for:
  - what
- id: setter-guard
  call: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  data: '0x906e6cc80000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  reverts_with: Clave publica invalida
  says: the owner reaches the bot-address setter and the zero address is rejected
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  data: '0x906e6cc80000000000000000000000002855b9f242d28bd77b1a18614892eaa6a1ccd035'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Solo owner
  says: only the owner can store a new bot address
  for:
  - notes
- id: set-bot-tx
  tx: '0xb4e1b690278370efc30ab9886e8cecde4bf97d49d3be444934df1f3970b5a89d'
  to: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  ok: true
  says: the owner's recent call that set the current bot address (input is the setter with the address now at slot
    9)
  for:
  - action
  - evidence-2
- id: precompile
  bytecode: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  has: '0x60015afa'
  says: one call site pushes the precompile address 0x01 and forwards all remaining gas, so the recovery is not
    capped below the new price
  for:
  - evidence-1
  - justification
  - what
- id: eip191
  bytecode: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the signed message is a personal-sign digest of a 32-byte hash
  for:
  - what
- id: firma-invalida
  bytecode: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  has: '0x4669726d6120696e76616c696461'
  says: a wrong or empty recovery reverts with 'Firma invalida'
  for:
  - evidence-1
  - what
- id: falta-clave
  bytecode: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  has: '0x46616c7461206c6120636c617665207075626c6963612064656c20626f74'
  says: with no bot address stored the path reverts and names the setter
  for:
  - notes
- id: sig-nonce
  bytecode: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  has: '0x4e6f6e6365206465206669726d6120696e76616c69646f206f20796120757361'
  says: the signed path checks a per-buyer signature nonce
  for:
  - notes
- id: compra
  bytecode: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  has: '0x53696e2073746f636b20616c20726567697374726172206c6120636f6d707261'
  says: the verified path is a purchase ('Sin stock al registrar la compra' revert in the same function)
  for:
  - what
- id: erc1155
  selector: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  fn: onERC1155Received(address,address,uint256,uint256,bytes)
  says: the contract receives ERC-1155 tokens
  for:
  - notes
- id: no-erc1271
  bytecode: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 interface for a signer with code
  for:
  - notes
- id: name-line
  source: '0xa22dfac8a773b8bda538da17b447c17d3ff60226'
  file: src/SC_EMV_NFT_SFT_Ventas_Gen.sol
  line: 53
  has: contract SC_EMV_NFT_SFT_Ventas_Gen
  says: the verified source declares the contract with this name
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a22dfac8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SC_EMV_NFT_SFT_Ventas_Gen shop (sibling of the 0x883156d1 card filed in batch 11): buyNft requires
    a ticket whose ecrecover recovery equals the single stored bot address in slot 9 (set by the owner ponerClavePublicaDelBot
    — the owner''s setter transaction at block 26,210,435 installed the current key; non-owner reverts ''Solo owner'',
    zero address ''Clave publica invalida''), correcting the old note''s claim that the trusted signer is the owner.
    Re-rated LOW to INFORMATIONAL: PQ-17 migration notice, dormant — the purchase path is paused at the block (owner-liftable
    via reanudarTienda, so not closed for good); once unpaused, purchases revert when the bot account takes real
    code (OZ tryRecover maps the empty precompile return to InvalidSignature; an EIP-7702 delegation keeps working).
    The signature is checked in the same call that uses it (sigNonce blocks replay); the single precompile call
    forwards all gas (no PQ-14); no ERC-1271 selector; 0 USD held; no recovery observed in the trace window and
    two 90-day calls untraced (stated). Card stays a candidate; the header states the tool-read contract name, backed
    by a source check of the verified declaration line (the source was verified after the dossier was built). Author
    and refuter agree (18 re-run checks); no sentence changed by the re-settles.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settled by source and node: buyNft (0xc6055bc7) requires recovery to the stored bot (slot 9, owner-only setter), path paused at the block, bot and owner hold no code; no duplicate."
  claims: "529ff7aa6a32f26923434d6a5848b2627d421070b2c406b4777567e5ed8189e0"
related: []
---

## What happens

A purchase goes through only with a signature that recovers to one stored bot address. The purchase path is paused. If the bot account takes real code, its signature stops recovering, so purchases revert until the owner stores a new address; an EIP-7702 delegation keeps working.

## Evidence

- The purchase code recovers each signature with the precompile and reverts as an invalid signature unless it matches the stored bot address ([bytecode](https://etherscan.io/address/0xa22dfac8a773b8bda538da17b447c17d3ff60226#code)).
- The owner set the current bot address in this transaction ([tx](https://etherscan.io/tx/0xb4e1b690278370efc30ab9886e8cecde4bf97d49d3be444934df1f3970b5a89d)).

## Reviewer notes

### Mechanism

Every call enters a selector dispatcher. One function (selector 0xc6055bc7, the token purchase) is the only caller of the signature helper: it checks the pause flag (high byte of slot 2), a per-buyer signature nonce and the timestamp in the signed message, then the helper loads the bot address from slot 9 (reverting 'Falta la clave publica del bot; llama ponerClavePublicaDelBot' when unset), hashes with the EIP-191 personal-sign prefix, calls the ecrecover precompile (0x01) forwarding all remaining gas, and reverts 'Firma invalida' when nothing comes back or the address differs. ponerClavePublicaDelBot(address) (0x906e6cc8) is owner-only (slot 1), rejects the zero address, writes slot 9. Ownership is two-step (transferOwnership proposes into slot 2, aceptarOwnership completes); slot 2's high byte is the pause flag, set and cleared by owner-only functions; the treasury and its proposal sit in slots 3 and 4. Runtime code only, no verified source: 22,298 bytes, no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No fixed gas on the recovery: the one call to the precompile forwards all remaining gas (GAS immediately before the call), so this is not a fixed-gas case.
- Ruled out: No ERC-1271 path for a signer with code: neither the final magic selector (0x1626ba7e) nor the legacy one (0x20c13b0b) appears in the runtime code.
- Ruled out: The row's earlier note said the trusted signer is the owner; the code keeps a separate bot address (slot 9) with its own owner-only setter, so the owner controls the setter, and the trusted key is the bot address.
- Ruled out: No second purchase path found: the signature helper has one caller, and the code has one precompile call site; the token-moving functions beside the purchase are owner-gated withdrawals, and no other selector reaches the helper.
- Ruled out: The signature is checked in the same call that uses it, not re-checked after another party relied on it, and it is not the buyer's own signature: the recovered address is the stored bot, not the caller.
- Ruled out: The pause is not permanent: an owner-only function clears the pause flag, and the owner is a live externally owned account, so the signed path can open again.
- Ruled out: The study's trace shows no recovery by this address in its window, and its three latest traced calls (all succeeded) were configuration: two treasury steps and the bot-key change; two further calls in the 90-day window are untraced, so whether a purchase ran recently is not established.
- Ruled out: No replay is cited: the study's record holds no replay for this family, and the traced recent transactions are configuration calls, not signature checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
