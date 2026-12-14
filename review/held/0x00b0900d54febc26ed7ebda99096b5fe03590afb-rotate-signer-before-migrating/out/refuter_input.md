# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Rotate the signer key before its account takes real code

Contract: unnamed 0x00b0900d54febc26ed7ebda99096b5fe03590afb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 4 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x00b0900d54febc26ed7ebda99096b5fe03590afb#code)

Why this severity: The signed path stops once the signer's account takes real code; the owner can install another key first.

What happens: A signed call passes only when the recovered address equals the key in storage that signer() returns. The owner replaces it with setSigner; queue, trades and volume read zero. Once the signer's account takes real code, recovery returns nothing and signed calls revert until a new key is set.

What the team can do: Call setSigner with a new key before the signer's account takes real code.

Evidence:
- [signer()](https://etherscan.io/address/0x00b0900d54febc26ed7ebda99096b5fe03590afb#code) returns 0xA10e561A9679ecf68CEf0260a8F95A6117876F1d, the address in storage slot 2; that account has no code.
- [The code](https://etherscan.io/address/0x00b0900d54febc26ed7ebda99096b5fe03590afb#code) compares the recovered address with slot 2 and reverts 0x05312688 when they differ: a call with no valid signature is refused, and so is a well-formed signature that recovers another address.
- [The owner](https://etherscan.io/address/0x0bd668F035Fc723e506882FD177D19C02744a808) is a key with no code that has sent 5 transactions; setSigner from it does not revert, from another account it reverts NotOwner.

# Sentences of What happens

- what-1: A signed call passes only when the recovered address equals the key in storage that signer() returns.  (checks: signer, slot2, ecgas, cmp, sigrevert, sigpass)
- what-2: The owner replaces it with setSigner; queue, trades and volume read zero.  (checks: owner, slot0, setsel, setowner, setstranger, setstore, queued, trades, volume)
- what-3: Once the signer's account takes real code, recovery returns nothing and signed calls revert until a new key is set.  (checks: signercode, signernonce, ecgas, sigrevert, setowner)

# Other parts and their checks

- evidence-1: checks signer, slot2, signercode
- evidence-2: checks sigrevert, real-sig, cmp, ecgas
- evidence-3: checks ownercode, ownernonce, setowner, setstranger
- justification: checks sigrevert, signercode, setowner, ecgas, cmp
- action: checks setowner, setstranger, setsel, signercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] signer: the key signer() returns at the block
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "signer()(address)", "is": "0xA10e561A9679ecf68CEf0260a8F95A6117876F1d"}
    found: 0xa10e561a9679ecf68cef0260a8f95a6117876f1d
- [ok] slot2: the key signer() returns sits in storage slot 2, where a setter can replace it
    {"storage": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "slot": 2, "is": "0x000000000000000000000000a10e561a9679ecf68cef0260a8f95a6117876f1d"}
    found: 0x000000000000000000000000a10e561a9679ecf68cef0260a8f95a6117876f1d
- [ok] owner: the owner at the block
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "owner()(address)", "is": "0x0bd668F035Fc723e506882FD177D19C02744a808"}
    found: 0x0bd668f035fc723e506882fd177d19c02744a808
- [ok] slot0: the owner is the address in storage slot 0
    {"storage": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "slot": 0, "is": "0x0000000000000000000000000bd668f035fc723e506882fd177d19c02744a808"}
    found: 0x0000000000000000000000000bd668f035fc723e506882fd177d19c02744a808
- [ok] ownercode: the owner is an account with no code, so a key
    {"code": "0x0bd668f035fc723e506882fd177d19c02744a808", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner key has sent transactions, so it is in use
    {"nonce": "0x0bd668f035fc723e506882fd177d19c02744a808", "min": 1}
    found: 5
- [ok] signercode: the signer's account has no code at the block
    {"code": "0xa10e561a9679ecf68cef0260a8f95a6117876f1d", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the signer key has never sent a transaction; such a key is presumed live
    {"nonce": "0xa10e561a9679ecf68cef0260a8f95a6117876f1d", "is": 0}
    found: 0
- [ok] setsel: the code has a setSigner(address) entry point
    {"selector": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "setSigner(address)"}
    found: 0x6c19e783 present
- [ok] no1271a: no final ERC-1271 entry point, so a signer with code is never asked
    {"selector": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: no legacy ERC-1271 entry point either
    {"selector": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] setowner: the owner can install another key with setSigner
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "setSigner(address)()", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x0bd668F035Fc723e506882FD177D19C02744a808", "is": []}
    found: 
- [ok] setstranger: another account cannot: setSigner reverts NotOwner
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "setSigner(address)()", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x0000000000000000000000000000000000000002", "reverts_with": "0x30cd7471"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x30cd7471'})
- [ok] sigrevert: a call whose recovered address is not the stored key reverts with the code's own error
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "data": "0x9e84d86b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0x05312688"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x05312688'})
- [ok] sigpass: with slot 2 set to the address that signature recovers, the same call passes
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "data": "0x9e84d86b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "override": {"0x00b0900d54febc26ed7ebda99096b5fe03590afb": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}, "is": "0x"}
    found: 0x
- [ok] ecgas: the recovery is a staticcall to the ecrecover precompile that forwards all gas
    {"bytecode": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "has": "5f808052909160809060015afa"}
    found: present in 24,365 bytes
- [ok] cmp: the recovered address is compared with the address in slot 2, and a mismatch jumps to a revert
    {"bytecode": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "has": "5b6145f46145ef60025461044f565b61044f565b6001600160a01b03909116036146e257"}
    found: present in 24,365 bytes
- [ok] setstore: setSigner overwrites the address in slot 2 with the new key
    {"bytecode": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "has": "600280546001600160a01b0319166001600160a01b039092169182179055"}
    found: present in 24,365 bytes
- [ok] queued: no deposits are queued at the block
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "queueLen()(uint256)", "is": 0}
    found: 0
- [ok] trades: the trade counter reads zero at the block
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "trades()(uint256)", "is": 0}
    found: 0
- [ok] volume: the volume counter reads zero at the block
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "volume()(uint256)", "is": 0}
    found: 0
- [ok] paused: the contract is not paused, so its owner can use it
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] ownertx: the owner's last call to the contract succeeded
    {"tx": "0xbbe0123749d198c1c243045956509d7effb96e344dedaa77cfceb739a77dec78", "to": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "ok": true}
    found: block 26,186,876, to 0x00b0900d54febc26ed7ebda99096b5fe03590afb, succeeded
- [ok] ethbal: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x00b0900d54febc26ed7ebda99096b5fe03590afb"], "is": 0}
    found: 0
- [ok] usdcbal: the address holds no USDC at the block
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x00b0900d54febc26ed7ebda99096b5fe03590afb"], "is": 0}
    found: 0
- [ok] wethbal: the address holds no WETH at the block
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0x00b0900d54febc26ed7ebda99096b5fe03590afb"], "is": 0}
    found: 0
- [ok] real-sig: a well-formed signature that recovers another address is refused with BadSig while slot 2 holds zero
    {"call": "0x00b0900d54febc26ed7ebda99096b5fe03590afb", "data": "0x9e84d86b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a0b37f8fba683cc68f6574cd43b39f0343a50008bf6ccea9d13231d9e7e2e1e411edc8d307254296264aebfc3dc76cd8b668373a072fd64665b50000e9fcce521c00000000000000000000000000000000000000000000000000000000000000", "override": {"0x00b0900d54febc26ed7ebda99096b5fe03590afb": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}, "reverts_with": "0x05312688"}
    found: reverted (eth_call: {'data': '0x05312688', 'code': 3, 'message': 'execution reverted'})
