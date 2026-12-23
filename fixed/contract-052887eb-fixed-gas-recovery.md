---
id: contract-052887eb-fixed-gas-recovery
format: 2
title: Two-key wallet holding Telcoin can never pay out once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Every payout needs recoveries given a fixed 3,072 gas; the code has no proxy, upgrade or sweep path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x052887eb51c9963370cffd016a691419a9447b91'
  code: bytecode
  code_url: https://etherscan.io/address/0x052887eb51c9963370cffd016a691419a9447b91#code
  copies: 1168
  family: cb74eed3c5a8d79fc97559dd179a9eb0
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Sign a transfer of the TEL tokens to a new wallet before EIP-8151 activates; this code has no upgrade path.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x052887eb51c9963370cffd016a691419a9447b91'
  has: 6001610c00fa
  says: the precompile is called by STATICCALL with a fixed 3,072 gas
  for:
  - evidence-1
  - justification
  - what
- id: gas-fail
  bytecode: '0x052887eb51c9963370cffd016a691419a9447b91'
  has: 6001610c00fa15156100d057fe
  says: a failed precompile call jumps to INVALID
  for:
  - evidence-1
  - what
- id: dispatch
  bytecode: '0x052887eb51c9963370cffd016a691419a9447b91'
  has: 63f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists two payouts, three setters and two getters, and any other call stops
  for:
  - justification
  - what
- id: owner-check
  bytecode: '0x052887eb51c9963370cffd016a691419a9447b91'
  has: '805415811517'
  says: the first recovered signer's slot must be non-zero
  for:
  - what
- id: priv-check
  bytecode: '0x052887eb51c9963370cffd016a691419a9447b91'
  has: '90506003815414158115'
  says: the second recovered signer's slot must equal 3
  for:
  - what
- id: erc20-pay
  bytecode: '0x052887eb51c9963370cffd016a691419a9447b91'
  has: 63a9059cbb6000528160205282604052602060006044601c6000855af1
  says: the token payout calls the token's transfer forwarding all gas
  for:
  - action
- id: addowner
  bytecode: '0x052887eb51c9963370cffd016a691419a9447b91'
  has: '600435600081541415303314151715'
  says: adding a key requires the caller to be this contract itself
  for:
  - what
- id: no-proxy
  storage: '0x052887eb51c9963370cffd016a691419a9447b91'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x052887eb51c9963370cffd016a691419a9447b91'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function
  for:
  - justification
  - what
- id: no-sweep
  selector: '0x052887eb51c9963370cffd016a691419a9447b91'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: no owner token sweep
  for:
  - justification
  - what
- id: no-withdraw
  selector: '0x052887eb51c9963370cffd016a691419a9447b91'
  fn: withdraw()
  absent: true
  says: no owner withdraw
  for:
  - notes
- id: last-tx
  tx: '0x202d8ad603c7782fc1db637e61f3865e3c5de96a6bfcd63a8d3b99b9ab43e7c6'
  to: '0x052887eb51c9963370cffd016a691419a9447b91'
  ok: true
  says: the latest signed call to the wallet succeeded
  for:
  - evidence-2
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xb399b3b1c051b24ac4767b5371f6fa5fafe24fd5f6921a467bfa29c6b0b69bb0000000000000000000000000000000000000000000000000000000000000001b71cf6112412670048cef4b92de9988e3813d139cac1e0f9de6e315b03e84d9b34c4c0b1ef8541269e54661798de45a5b960f45d0fe3155ef09d8c70fb7d1ee41'
  is: '0x000000000000000000000000b5b01753a6a0166b1ca132dfc09cc1b9867efb50'
  says: the first signature of that call recovers 0xb5b01753
  for:
  - evidence-2
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0xb399b3b1c051b24ac4767b5371f6fa5fafe24fd5f6921a467bfa29c6b0b69bb0000000000000000000000000000000000000000000000000000000000000001cddbceebff61f3e2a7235845034b8297f1141481f1b040113de7ddbb09bf199ec39d84a9c339edc8eb848108e91f504f31ae6ad8d24961b74368fb183106d8d80'
  is: '0x00000000000000000000000031c609ecf33a1cc981c6a58ad77dbcd66f8f200b'
  says: the second signature of that call recovers 0x31c609ec
  for:
  - evidence-2
- id: k1
  storage: '0x052887eb51c9963370cffd016a691419a9447b91'
  slot: '0x000000000000000000000000b5b01753a6a0166b1ca132dfc09cc1b9867efb50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xb5b01753 is a privileged key
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k2
  storage: '0x052887eb51c9963370cffd016a691419a9447b91'
  slot: '0x00000000000000000000000031c609ecf33a1cc981c6a58ad77dbcd66f8f200b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x31c609ec is a privileged key
  for:
  - action
  - evidence-2
  - what
  - whose
- id: c1
  code: '0xb5b01753a6a0166b1ca132dfc09cc1b9867efb50'
  is: empty
  says: key 1 has no code
  for:
  - action
  - what
- id: c2
  code: '0x31c609ecf33a1cc981c6a58ad77dbcd66f8f200b'
  is: empty
  says: key 2 has no code
  for:
  - action
  - what
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x052887eb51c9963370cffd016a691419a9447b91'
  is: '578345700'
  says: the wallet holds 5,783,457.00 TEL (2 decimals)
  for:
  - action
  - evidence-3
  - what
  - whose
- id: tel-old
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x052887eb51c9963370cffd016a691419a9447b91'
  is: '2039037700'
  says: the wallet holds 20,390,377.00 of the old TEL token
  for:
  - evidence-3
- id: spam1
  call: '0x525fc44cbe181c1108c209091b5eec5a5028190d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x052887eb51c9963370cffd016a691419a9447b91'
  is: '40000'
  says: a spam airdrop token balance
  for:
  - notes
- id: spam2
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x052887eb51c9963370cffd016a691419a9447b91'
  is: '1000000000000000000'
  says: a spam airdrop voucher balance
  for:
  - notes
- id: spam1155
  call: '0x3cda14f624f763220479ab0490115a8bd6e42b05'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x052887eb51c9963370cffd016a691419a9447b91'
  - '1'
  is: '1'
  says: a spam ERC-1155 balance
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x052887eb51c9963370cffd016a691419a9447b91'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed-gas recovery holds: the only STATICCALL to 0x01 (0x00c8) uses 3,072 gas, then INVALID; both payouts recover two signers through it; k1/k2 slot 3, no code; no other exit"
  claims: "17580c81c58e130ea518817be71b48d672fa5170fd8ebeb261e78c15a2601a70"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet holds Telcoin and pays out only when a key and a privileged co-signer both sign; the signed path is live, with two privileged keys set. Each signature check gets a fixed 3,072 gas, so under EIP-8151 every payout and key change fails, and nothing else moves the tokens.

## Evidence

- The [runtime bytecode](https://etherscan.io/address/0x052887eb51c9963370cffd016a691419a9447b91#code) gives the signature precompile a fixed 3,072 gas and stops if that call fails.
- Its [last signed call](https://etherscan.io/tx/0x202d8ad603c7782fc1db637e61f3865e3c5de96a6bfcd63a8d3b99b9ab43e7c6), in December 2022, was signed by its two privileged keys, both still set.
- It holds [5,783,457 TEL and 20,390,377 of the old TEL token](https://etherscan.io/address/0x052887eb51c9963370cffd016a691419a9447b91#asset-tokens) and no ETH.

## Reviewer notes

### Mechanism

Unverified code, same code hash as the filed card's wallet (1,041 bytes). Seven selectors: payouts 0x9d55b53f (ETH or any call) and 0xf063042d (ERC-20 transfer), setters 0x7065cb48/0x173825d9/0x7fb372b0 (msg.sender must be this contract), getters 0x2f54bf6e/0xc19d93fb; unknown selectors stop. Both payouts recover a first signer whose storage slot (keyed by the raw address) must be non-zero and a second whose slot must be 3, through one STATICCALL(3072, 0x01) that hits INVALID on failure. Under EIP-8151 a recovery needs at least 3,200 gas, so every payout and every setter (reachable only by a signed self-call) fails. 0xf063042d sends the token with an ERC-20 transfer forwarding all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,168 addresses run this code.
- Ruled out: an owner sweep or upgrade: no selector beyond the seven in the dispatcher; transferAnyERC20Token, withdraw(), upgradeTo absent; EIP-1967 slot empty.
- Ruled out: a dormant or closed path: the latest signed call (tx 0x202d8ad6, block 16,123,494, addOwner 0xbab2bbb4) recovers 0xb5b01753 and 0x31c609ec, both slot 3, no code; owners 0xbab2bbb4, 0x8677740c, 0xfe1ec663, 0x2fc55bdd (added by earlier signed calls) are slot 1; no pause flag in the code.
- Ruled out: holdings: Etherscan's token lists (lead) show TEL, old TEL, two spam ERC-20s (40,000 and 1e18 units) and one spam ERC-1155 (1 unit), no ERC-721; none is priced, so value.usd is 0 and the board's earlier $8,473 is stale or unpriced.
- Ruled out: an ERC-1271 path: the 0x2f54bf6e staticcall in 0xf063042d asks another wallet's isOwner, not ERC-1271, and runs after both recoveries.

### Questions

- A CRITICAL card waits for a reader of another model family before it is confirmed (SWARM.md): its facts are checked, its confirmation is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
