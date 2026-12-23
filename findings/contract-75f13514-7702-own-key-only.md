---
id: contract-75f13514-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988#code
  proxy_of:
  copies: 50
  family: '0x69b285fe5021a877bf7d354b771eb54320ef0f54b64eaddb08c4e9c44dde7c02'
  upgradeable:
  admin:
value:
  usd: 20
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988'
  is: delegation
  target: '0x3e90de45bf3735f42f43c281cc925ae8bef88dca'
  says: the account's code is an EIP-7702 delegation to 0x3e90de45
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988'
  is: 12
  says: the account's nonce is 12
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988'
  is: '14433573332508496'
  says: the account holds 0.0144 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988'
  data: '0x1626ba7ec8b17b3b76c08fd072061875642b0ad03fcee53b66045ce243daff48b96da7b300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041f00c0adf9d07cce577d4db37326ca5cbe7ba91cd2ff084ee638ee02f90eef850100781c77501dd5727a098f4a8455178a63930f0faf979ef33ef02045fdf607b1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988'
  data: '0x1626ba7ec8b17b3b76c08fd072061875642b0ad03fcee53b66045ce243daff48b96da7b300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041db00e14932cdca8fc742af097a8b3b4e048f1687e48caa603af4ccc818e6c94364da1b07a8ab668901462d4b8ea27e76f6b548db09bbb7c2527b12ad41c2bf5b1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xae3d57806957a6c66add0bb8f220c57011d78576793770c12d5806fbf45ec81b'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes

- id: ctrl
  bytecode: '0x3e90de45bf3735f42f43c281cc925ae8bef88dca'
  has: 2fc38945fca33e444c25e6e0c7212238fd335b87
  says: execute names one fixed caller beside the account
  for:
  - evidence-2
  - notes

- id: ctrlcode
  code: '0x2fc38945fca33e444c25e6e0c7212238fd335b87'
  is: contract
  says: the fixed caller is a contract
  for:
  - notes

- id: pxy4impl
  call: '0x2fc38945fca33e444c25e6e0c7212238fd335b87'
  data: '0x5c60da1b'
  is: '0x000000000000000000000000a033b9e0f363ee903f50e04b7588ed65da4919c7'
  says: the proxy's implementation is 0xa033b9e0f363ee903f50e04b7588ed65da4919c7
  for:
  - notes
- id: pxy4owner
  call: '0x2fc38945fca33e444c25e6e0c7212238fd335b87'
  data: '0x117803e3'
  is: '0x000000000000000000000000ac94d63dda055b5b4a9c499775632d95802b860c'
  says: the implementation's OWNER() is 0xac94d63dda055b5b4a9c499775632d95802b860c, the account its calls act on the say of
  for:
  - notes
- id: pxy4senders
  call: '0x2fc38945fca33e444c25e6e0c7212238fd335b87'
  data: '0x2afde63c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the implementation's sender allowlist is empty (senderCount is 0)
  for:
  - notes
- id: pxy4no1271
  selector: '0xa033b9e0f363ee903f50e04b7588ed65da4919c7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 check, so it verifies no signature of the account
  for:
  - notes
- id: pxy4ownlive
  nonce: '0xac94d63dda055b5b4a9c499775632d95802b860c'
  min: 1
  says: the OWNER's key has sent transactions, so it is live
  for:
  - notes

- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; own1271 and other1271 show the ERC-1271 check accepts the account own key only; the bytecode checks name the other caller the card describes"
  claims: "8bfb9132d504b210c4fe8e18610114ec246c46e85bb46ccb173c857fb0d154d9"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the own-key ERC-1271 accept and other-key refuse, and the proxy's implementation 0xa033b9e0 with no ERC-1271 selector, OWNER 0xac94d63d live, and an empty sender allowlist."
  claims: "7891b9df67f22139f2ce3a54461ef5957e78ef5eeafd7e346d8ea8bb12f9b016"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the own-key ERC-1271 accept and other-key refuse, and the proxy's implementation 0xa033b9e0 with no ERC-1271 selector, OWNER 0xac94d63d live, and an empty sender allowlist."
  claims: "f78bda21963185b90abb0676f6a067588648632bbda07f64494a573a7e32ddaf"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the own-key ERC-1271 accept and other-key refuse, and the proxy's implementation 0xa033b9e0 with no ERC-1271 selector, OWNER 0xac94d63d live, and an empty sender allowlist."
  claims: "4f4351ccad9b98f5c51efae12dc7173ae1210496f33bddb9a8d5f4508ca07b2d"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the own-key ERC-1271 accept and other-key refuse, and the proxy's implementation 0xa033b9e0 with no ERC-1271 selector, OWNER 0xac94d63d live, and an empty sender allowlist."
  claims: "0cfeb84110700b823796b63155aed299a80efd5781305654a3e3eb3a075db22d"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account's ERC-1271 check accepts the signature of its own EIP-7702 authorization and refuses the same hash signed by another key. All 15 checks re-ran ok on the node at block 26,590,000."
  claims: "3993f1931aba67fc348ee0e58d5dd60cee7f6500f0d118fa84e9b1b2a4c8f609"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only its own key, and a fixed proxy contract may run calls that acts for it without a signature. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xae3d57806957a6c66add0bb8f220c57011d78576793770c12d5806fbf45ec81b) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x3e90de45bf3735f42f43c281cc925ae8bef88dca#code) is unverified bytecode whose execute answers the account itself or one fixed proxy contract.
- The [account](https://etherscan.io/address/0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988) delegates to this code, has nonce 12 and holds 0.0144 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x3e90de45bf3735f42f43c281cc925ae8bef88dca. From the decompiled code: execute (0xb61d27f6) and the ERC-7821 execute (0xe9ae5c53) run only for the account itself or the fixed caller 0x2fc38945fca33e444c25e6e0c7212238fd335b87, a proxy whose implementation is 0xa033b9e0f363ee903f50e04b7588ed65da4919c7 at the block; isValidSignature recovers a 65-byte signature and requires the account's address. The rest are token-receiver hooks and view helpers. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

The proxy verifies no signature of the account: no isValidSignature selector and no ecrecover call in its implementation's decompiled body. Its OWNER() is 0xac94d63dda055b5b4a9c499775632d95802b860c (an EOA with 5 transactions at the block), its sender allowlist is empty at the block (senderCount 0) — it acts on its owner's say.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x3e90de45bf3735f42f43c281cc925ae8bef88dca)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x75f13514a72a7bbb03ccebf8a2423ceef2e7a988: not verified
- Sourcify/Blockscout for 0x3e90de45bf3735f42f43c281cc925ae8bef88dca: not verified
- value at block 26,590,000: 0.01 ETH + 0 priced tokens = $20
- Delegated accounts: 50 accounts delegate to 0x3e90de45 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.01 ETH + 0 priced tokens = $20.
- The own-key call uses the authorization in transaction 0xae3d57806957a6c66add0bb8f220c57011d78576793770c12d5806fbf45ec81b: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- The proxy was read through its getters at the block (implementation, OWNER, senderCount); its implementation's decompiled body holds 8 CALLs, 1 STATICCALL, 0 DELEGATECALL and no ecrecover call.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: answered the open question (parithosh:01a25f3a-cd7a, Zhipu GLM): the proxy checks no signature of the account (no ERC-1271 selector in its implementation, no ecrecover call in its body); it acts on its OWNER 0xac94d63d…, and no sender is allowlisted at the block (senderCount 0). Candidate: the finder's own check cannot confirm (another participant must).
