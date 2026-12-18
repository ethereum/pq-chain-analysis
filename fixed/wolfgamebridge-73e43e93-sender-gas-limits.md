---
id: wolfgamebridge-73e43e93-sender-gas-limits
format: 2
title: WolfGameBridge mints sent with tight gas limits can run out under EIP-8151
status: candidate
severity: LOW
justification: A real mint left less spare gas than EIP-8151 adds for its signature check; its sender sets the limit
  and can resend.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  name: WolfGameBridge
  code: verified
  code_url: https://etherscan.io/address/0x62074e272aeff86303062ba3a7a97e51a947972e#code
  proxy_of: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x31d97c2fb910232c9b458eff69a9fc1267e39765'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate mint gas limits after EIP-8151 activates; a mint that runs out of gas can be sent again.
evidence_level: source
checks:
- id: impl
  storage: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000062074e272aeff86303062ba3a7a97e51a947972e'
  says: the proxy runs WolfGameBridge at 0x62074e27
  for:
  - what
- id: impl-then
  storage: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000062074e272aeff86303062ba3a7a97e51a947972e'
  at: 26368559
  says: the proxy ran the same implementation just before the cited mint
  for:
  - notes
- id: proxy-gas
  bytecode: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  has: 3660008037600080366000845af4
  says: the proxy DELEGATECALLs the implementation with all remaining gas
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  lines:
  - 63
  - 67
  has: address _recoveredAddress = ECDSA.recover(
  says: mint recovers the signer of the caller and mintId with ECDSA
  for:
  - evidence-2
  - what
- id: sigcheck
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 68
  has: require(signerAddress == _recoveredAddress, "Invalid signature");
  says: the recovered address must be the stored signer
  for:
  - evidence-2
  - what
- id: recip
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 74
  has: recipients[0] = msg.sender;
  says: the minted token goes to the caller
  for:
  - what
  - whose
- id: migrate
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 78
  has: woolfGen2.migrate(recipients, tokenIds);
  says: mint has the WoolfGen2 contract mint the token
  for:
  - what
  - whose
- id: resend-check
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 61
  has: require(mintIds[_mintId] == 0, "Already minted");
  says: only an unrecorded mintId can be minted
  for:
  - action
  - justification
- id: resend-set
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 71
  has: mintIds[_mintId] = tokenId;
  says: the mintId is recorded inside the call, undone if it reverts
  for:
  - action
  - justification
- id: ecdsa148
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-2
  - what
- id: ecgas
  bytecode: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  fn: signerAddress()(address)
  args: []
  is: '0x621497209057bb725418eBf39A5D738FebAA3075'
  says: the stored signer at the block
  for:
  - notes
- id: signer-then
  code: '0x621497209057bb725418ebf39a5d738febaa3075'
  is: empty
  at: 26368559
  says: the signer had no code before the cited mint, so its recovery succeeds and pays the cold surcharge
  for:
  - evidence-1
  - justification
  - what
- id: minted
  call: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  fn: mintIds(uint256)(uint256)
  args:
  - '4570'
  is: '26208'
  says: the cited mint's mintId 4570 is recorded with token 26208
  for:
  - notes
- id: sender-then
  code: '0x4229d46a8159892b2886a99a063b3a15455d24b8'
  is: delegation
  at: 26368559
  says: the mint's sender holds an EIP-7702 delegation; it set its own gas limit
  for:
  - notes
- id: owner
  call: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  fn: owner()(address)
  args: []
  is: '0x31D97c2fB910232C9B458eFf69a9fc1267e39765'
  says: the owner who can upgrade or replace the signer
  for:
  - notes
- id: tx
  tx: '0x01a0826823fa8562c8301fc3c43f580ef65773cc998c69f2467c00cbd752ba73'
  to: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  ok: true
  says: a real mint(4570) with limit 102,698 used 100,731 gas and succeeded
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/78597b809ff30dec636687e60885710b3d227972/EIPS/eip-8151.md#L76
  says: EIP-8151 charges 3,100 more for a successful recovery of a cold address
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-73e43e93, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: WolfGameBridge proxy: a real mint (0x01a08268) left 1,967 gas spare, below the 3,100 extra a cold
    recovery costs under EIP-8151, and the recovery gets all remaining gas, so the sender''s gas limit is the fix
    and a failed mint can be resent. LOW PQ-18, candidate (no replay of that mint). Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Tx 0x01a08268 mint(4570) has limit 102,698 and used 100,731 (1,967 spare); signer 0x62149720 is cold and codeless, and EIP-8151 Gas Cost adds 3,100; mint forwards all gas"
  claims: "6eef34449cc36c9447eba982551b4b5fae349b682e6467ba0c7b2e688dc1efb2"
related: []
---

## What happens

WolfGameBridge mints a WoolfGen2 NFT to the caller once a stored signer's ECDSA signature approves it, giving the check all remaining gas. A real mint used 100,731 of its 102,698 gas limit; EIP-8151 adds 3,100 gas to that check, so the same mint would run out of gas.

## Evidence

- [A real mint](https://etherscan.io/tx/0x01a0826823fa8562c8301fc3c43f580ef65773cc998c69f2467c00cbd752ba73) used 100,731 of its 102,698 gas limit: 1,967 spare, less than the 3,100 EIP-8151 adds.
- [mint](https://etherscan.io/address/0x62074e272aeff86303062ba3a7a97e51a947972e#code) recovers the signer with ECDSA, which calls the precompile with all remaining gas; no gas amount is fixed in the code.

## Reviewer notes

### Mechanism

The proxy delegates every call with all gas to WolfGameBridge at 0x62074e27 (EIP-1967 slot, same before the mint). mint (WolfGameBridge.sol lines 60-79) refuses a used mintId (61), hashes the caller and mintId (63), recovers the signer with OpenZeppelin ECDSA.recover (64-67), whose ecrecover (ECDSA.sol 148) is a STATICCALL to address 1 with all remaining gas, requires it to equal signerAddress (68), records the mintId (71) and calls woolfGen2.migrate to send the next token id to the caller (73-78). Tx 0x01a0826823fa8562c8301fc3c43f580ef65773cc998c69f2467c00cbd752ba73 (block 26,368,560) is a direct mint(4570) from 0x4229d46a8159892b2886a99a063b3a15455d24b8 to this proxy: limit 102,698, used 100,731, token 26,208 minted (mintIds(4570) = 26208 at the block). The recovered signer 0x621497209057bb725418ebf39a5d738febaa3075 has no code and is neither the sender, the recipient, the block's coinbase nor in an access list, so it is cold: EIP-8151 charges 3,100 more for the recovery (EIP text, Gas Cost), above the 1,967 left. A reverted mint leaves its mintId unrecorded (61, 71), so it can be sent again with a higher limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery STATICCALL to address 1 passes GAS (implementation bytecode), and the proxy delegates with GAS (proxy bytecode).
- Ruled out: the implementation 0x62074e272aeff86303062ba3a7a97e51a947972e as the card's address: it was settled as not affected (initializers disabled, zero owner and signer); the failing mint was sent to this proxy.
- Ruled out: the sender's EIP-7702 delegation (0x4229d46a... holds one before the block): the sender signs no message checked here; only the bridge signer's signature is recovered, and the sender set its own gas limit in a type-2 transaction.
- Ruled out: a migration notice for the bridge signer (owner can replace it with updateSignerAddress, line 88) is a separate root issue on this address and is not folded in here.
- Ruled out: a refund hiding a larger margin: a refund would only mean the mint consumed more than 100,731 during execution, so the spare is at most 1,967.

### Questions

- The dossier holds no replay of 0x01a0826823fa8562c8301fc3c43f580ef65773cc998c69f2467c00cbd752ba73 (runs today, eip8151, eip8151_more_gas). The row's note also cites a replay 0x9f401ea8 whose full hash I could not find. Until a replay is added, that this mint fails under EIP-8151 and passes with more gas rests on the gas arithmetic and on the code forwarding all gas, and the action gives no figure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
