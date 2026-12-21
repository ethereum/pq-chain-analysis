---
id: coinbasesmartwallet-96732e45-rotate-signer-before-migrating
format: 2
title: Coinbase wallet account must add an owner before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes real code without first adding another owner; the delegation keeps
  working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  name: CoinbaseSmartWallet
  project: coinbase
  code: verified
  code_url: https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code
  proxy_of: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  copies: 97191
  family: bd7d59480bdfece2d9b2b87d7ebca996
  upgradeable: 'yes'
value:
  usd: 933741
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: funds-locked
action: Tell holders to add a passkey or another owner (addOwnerPublicKey) before taking real code, or keep the
  EIP-7702 delegation.
evidence_level: source
checks:
- id: self-exec
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  lines: [207, 211]
  has: onlyEntryPointOrOwner
  says: execute is open to the EntryPoint, an owner or the account itself, with no signature on that path
  for: [notes]
- id: deleg
  code: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  is: delegation
  target: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  says: the account's code is an EIP-7702 delegation to Coinbase's EIP7702Proxy
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  is: 184
  says: 'the account has sent 184 transactions: an EOA in use'
  for:
  - notes
- id: impl
  storage: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  says: the proxy's ERC-1967 slot at the account points to CoinbaseSmartWallet
  for:
  - what
- id: cbname
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 335
  has: return ("Coinbase Smart Wallet", "1");
  says: the logic names itself Coinbase Smart Wallet
  for:
  - what
  - project
- id: proxyauthor
  source: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  file: src/EIP7702Proxy.sol
  line: 19
  has: /// @author Coinbase (https://github.com/base/eip-7702-proxy)
  says: the delegate proxy is Coinbase's
  for:
  - evidence-3
- id: next
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  fn: nextOwnerIndex()(uint256)
  is: '2'
  says: two owners were ever added
  for:
  - what
- id: removed
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  fn: removedOwnersCount()(uint256)
  is: '0'
  says: 'none was removed: the owners are indexes 0 and 1'
  for:
  - what
- id: own0
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  fn: ownerAtIndex(uint256)(bytes)
  args:
  - '0'
  is: '0x00000000000000000000000096732e45457c78e34d02fcea65c99420dbc45219'
  says: owner 0 is the account's own address
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: own1
  call: '0x96732e45457c78e34d02fcea65c99420dbc45219'
  fn: ownerAtIndex(uint256)(bytes)
  args:
  - '1'
  is: '0x000000000000000000000000f85210b21cc50302f477ba56686d2019dc9b67ad'
  says: owner 1 is the SpendPermissionManager contract
  for:
  - what
- id: spmname
  source: '0xf85210b21cc50302f477ba56686d2019dc9b67ad'
  file: src/SpendPermissionManager.sol
  line: 25
  has: contract SpendPermissionManager is EIP712 {
  says: owner 1 runs Coinbase's SpendPermissionManager
  for:
  - what
- id: spm1271
  selector: '0xf85210b21cc50302f477ba56686d2019dc9b67ad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: SpendPermissionManager answers no ERC-1271 request, so it signs nothing
  for:
  - what
- id: spmspend
  source: '0xf85210b21cc50302f477ba56686d2019dc9b67ad'
  file: src/SpendPermissionManager.sol
  lines:
  - 420
  - 422
  has: requireSender(spendPermission.spender)
  says: spend is called only by the spender of a permission
  for:
  - notes
- id: spmapprove
  source: '0xf85210b21cc50302f477ba56686d2019dc9b67ad'
  file: src/SpendPermissionManager.sol
  lines:
  - 277
  - 279
  has: requireSender(spendPermission.account)
  says: a permission is approved directly only by the account itself
  for:
  - notes
- id: uop
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 170
  has: if (_isValidSignature(userOpHash, userOp.signature)) {
  says: user operations are validated by the owner signature check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/ERC1271.sol
  line: 70
  has: 'if (_isValidSignature({hash: replaySafeHash(hash), signature: signature})) {'
  says: ERC-1271 replies come from the same owner signature check
  for:
  - evidence-1
  - what
- id: ownidx
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 299
  has: bytes memory ownerBytes = ownerAtIndex(sigWrapper.ownerIndex);
  says: the signature names a stored owner by index
  for:
  - evidence-1
  - what
- id: sigcheck
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 313
  has: return SignatureCheckerLib.isValidSignatureNow(owner, hash, sigWrapper.signatureData);
  says: an address owner's signature is checked by ecrecover, else by ERC-1271 on that owner
  for:
  - evidence-1
  - what
- id: passkey
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 321
  has: 'return WebAuthn.verify({challenge: abi.encode(hash), requireUV: false, webAuthnAuth: auth, x: x, y: y});'
  says: a passkey owner is checked by WebAuthn, not ecrecover
  for:
  - action
  - evidence-2
- id: p256
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: lib/webauthn-sol/src/WebAuthn.sol
  line: 162
  has: return FCL_ecdsa.ecdsa_verify(messageHash, webAuthnAuth.r, webAuthnAuth.s, x, y);
  says: WebAuthn verifies a P-256 signature, which EIP-8151 does not change
  for:
  - action
  - evidence-2
- id: addpk
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/MultiOwnable.sol
  lines:
  - 109
  - 110
  has: function addOwnerPublicKey(bytes32 x, bytes32 y) external virtual onlyOwner {
  says: an owner can add a passkey owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addaddr
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/MultiOwnable.sol
  line: 101
  has: function addOwnerAddress(address owner) external virtual onlyOwner {
  says: an owner can add an address owner
  for:
  - evidence-2
- id: checkowner
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/MultiOwnable.sol
  line: 272
  has: if (isOwnerAddress(msg.sender) || (msg.sender == address(this))) {
  says: owner functions accept an owner address or the account itself
  for:
  - action
  - evidence-2
  - what
- id: upgrade
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 331
  has: function _authorizeUpgrade(address) internal view virtual override(UUPSUpgradeable) onlyOwner {}
  says: any owner can upgrade the logic
  for:
  - notes
- id: proxyset
  source: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  file: src/EIP7702Proxy.sol
  lines:
  - 100
  - 101
  has: if (signer != address(this)) revert InvalidSignature();
  says: the proxy's setImplementation needs the account's own ECDSA signature
  for:
  - notes
- id: proxyfb
  source: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  file: src/EIP7702Proxy.sol
  lines:
  - 133
  - 134
  has: if (error == ECDSA.RecoverError.NoError && recovered == address(this)) {
  says: the proxy's ERC-1271 fallback accepts only the account's own key
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96732e45457c78e34d02fcea65c99420dbc45219'
  is: '417197668452220853808'
  says: the account holds 417.2 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-96732e45, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Live EOA (417.2 ETH) delegated by EIP-7702 to Coinbase''s EIP7702Proxy 0x7702...176c running the
    verified CoinbaseSmartWallet logic 0x0001...9e72 (upgradeable by an owner). The logic accepts user operations
    and ERC-1271 signatures only from a stored owner list: at the block owner 0 is the account itself and owner
    1 is SpendPermissionManager, which cannot sign (no ERC-1271; it can only pull to spenders of permissions the
    account approved). Moved from 7702-own-key-only (PQ-20) to rotate-signer-before-migrating (PQ-17), INFORMATIONAL:
    the code compares the recovery with a stored owner list the account can extend (addOwnerPublicKey/addOwnerAddress
    from itself), so per ''Choosing between patterns'' it is a stored-key notice, not own-address logic; the ERC-1271
    fallback to owner 0 lands on the same account and its recovery. Impact funds-locked: with real code the only
    signing owner stops counting and EIP-3607 stops sending. Action: add a passkey or another owner, or keep the
    delegation, before taking real code. Refuter agreed with no objection; reader read the sheet, no correction.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer is the account itself (owner 0), and execute is open to an owner or the account (onlyEntryPointOrOwner, CoinbaseSmartWallet.sol 80-82, 207-211; _checkOwner, MultiOwnable.sol 272): with real code the holder sends its own frame transaction calling execute, with no recovery on that path, and its own code runs before any signature check it makes (lead's ruling on #3437, 2026-12-19, self-signed accounts). Read by #3437."
related: []
---

## What happens

This account runs Coinbase Smart Wallet logic through an EIP-7702 delegation, which keeps working. Its only owner that signs is its own key; the other owner is a spending contract. With real code that key stops counting and the account cannot send: funds lock unless it adds an owner first.

## Evidence

- The [verified logic](https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code) accepts user operations and ERC-1271 signatures only from a stored owner, by ECDSA for an address.
- Its [owner functions](https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code) let an owner or the account itself add a passkey or address owner, which keeps signing.
- The [account](https://etherscan.io/address/0x96732e45457c78e34d02fcea65c99420dbc45219) delegates to Coinbase's proxy, is its own first owner and holds 417.2 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 184) whose code is the EIP-7702 indicator to Coinbase's EIP7702Proxy (0x7702...176c); its ERC-1967 slot points to CoinbaseSmartWallet (0x0001...9e72). The wallet keeps an owner set: owner 0 is the account's own address, owner 1 Coinbase's SpendPermissionManager (nextOwnerIndex 2, none removed). validateUserOp (170) and isValidSignature (ERC1271.sol 70) go through _isValidSignature, which picks the owner by index (299); an address owner is checked by Solady isValidSignatureNow (313): ecrecover must equal the owner, else the owner is asked through ERC-1271. A passkey owner is checked by WebAuthn over P-256 (321). The proxy adds own-key checks: setImplementation (EIP7702Proxy.sol 100-101) and the isValidSignature fallback (133-134). Under EIP-8151 the delegated account still recovers. Holding this logic as real code, its own key recovers nothing; the ERC-1271 call to itself returns to the same owner set or the proxy fallback; EIP-3607 stops it sending, so execute and owner functions are unreachable. Before that, the account itself (MultiOwnable 272) can add a passkey (109) or another address owner (101), which keeps signing and can upgrade through _authorizeUpgrade (331).

### Checks

- Header facts: this address alone, at block 26,438,999; 97,191 addresses run this code.
- Ruled out: the row's old root issue, account logic that accepts only the account's own key: the wallet logic compares the recovered address with a stored owner set that owner functions can extend (ownidx, sigcheck, addpk); only the proxy's setImplementation and its ERC-1271 fallback compare with address(this), and an owner can also upgrade through _authorizeUpgrade (upgrade). The notice is therefore filed as a stored owner key to rotate.
- Ruled out: an ERC-1271 route for the own key with real code: isValidSignatureNow asks the account itself, whose isValidSignature runs the same owner check (erc1271) and then the proxy's own-key fallback (proxyfb); nothing new signs.
- Ruled out: the second owner as a way out: SpendPermissionManager (spmname) has no isValidSignature selector (spm1271), so it cannot sign for the account; it calls execute only when a spender spends under a permission the account approved (spmspend, spmapprove).
- Ruled out: breaks-by-itself: the family's three replays (0xe416...a648 self, 0xb013...8eb4 signer, 0xefef...7f91 tight) all succeed under EIP-8151 alone as in their receipts; none fails here with nobody migrating.
- Ruled out: unused-implementation: this address is a live account (nonce 184, 417.2 ETH), not the implementation; the other 97,190 accounts running this code are their own rows and their owner sets can differ.
- Ruled out: key-state: owner 0 is this account, an EOA with an EIP-7702 delegation (deleg), which still recovers under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
