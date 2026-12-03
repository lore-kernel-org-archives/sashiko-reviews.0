Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796262142;
	b=GmpFXNjUPNvb6jY1mSQUPjdc0OjIHgPu5XEPlmSCwd/KlON6W9FX9LIYmEdmY7jjbbLm
	 q/IK2twi+geKoV5yme1bn7RtlNX+yUHZNxILBY2KqGhZP8hZiSoaKAV7R3tnwg8rEP4cJ
	 tjZyDAsnGFW5WPdCqMarFpMqdsUfFBI2keBjZKHJkDMVqIcp77z2DVX/lNrIb8Z73xDLe
	 qs1XJSnAfNLqqijoFovWjFZmTGfDgefYYifHBMh2GxwVTpEJWhMKe+s7yQmiwTCte0VAr
	 eUlOdstPd1TaCWQOYJa8b9rGmV4dWgl7SQiZZtT6UDaBzcjpLjbBMC+tAFyhMiYMVNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262142;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=orw5I/1LOWgBs/DPhDx2HXT+sg+lpipm3cwI8g/plLY=;
	b=T4S6m19BOld+HJYoFOyAcb7yY9/OBgbLUXFHQtajb4JCO7z/zIY7x0VCJUwY+aeNfnBY
	 9g5OAOFZ6igV/JEf1Gn1BcXx2Grr273zL5U0dEITiW0TMkd7u8meytg4YoXjCzDRjPrO/
	 7Msmxf0UkUDd7vMnAZ2gY4BpTNaovn5rESst5gcBwYlL35gEUodNGI4IztoIc7j0gSRZM
	 Uzi8Zh4rJjg/J2MDix++MsWqDzBPQOC+UJvnxsGJh7MRoQb8qH+Qd91FoLBxaamPPwNVu
	 /R/vO6scOKd1qi9tL5FMKuRxK3cJJQEG41YtMMNoBJX2YvPgEntGf1E6iNsRyp2nDMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=asgari.net;
	spf=pass smtp.mailfrom=asgari.net;
	dkim=pass header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=IIW58Ixa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE63606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 01:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FE63606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asgari.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asgari.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=IIW58Ixa
ARC-Seal: i=1; a=rsa-sha256; t=1796262116; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=K4IvAWs/aXVPu3HUhLBSA+hD4r2/F6+FrnWUHekbUkyFV67FGGPsET1MTCo0CqoicLggsgsdyBsadeg8H7jJjdTMrVg2U4tkLXRqQe/UCJq+NGxq1Y5Jlu+T6KvsadSyg9BxeWTJUaPp+qkqg/J6kXnuDgsIlOiZZdlIHNZXqKY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796262116; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=orw5I/1LOWgBs/DPhDx2HXT+sg+lpipm3cwI8g/plLY=; 
	b=hW/DF3FPDGFdph93dG02+zIWnj7ilnqa3KOlip0etj5T2swPAiBwDrZFsBREMAVzAYnCIoTAed4vAcx78DnozgIepYvvHYj8AGoETprwiEjGCkAQ3ocnujUJzNIuhYhWIhnGSbm0w8aD3FCrknHELl7DNqM51fC7VtsztJrh/eA=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=IIW58IxaVdfR6V9TWFpUSQN0HEd3wthc/0BfEAqi3Ga7EzRNmJRX7z91GYJtTX87lXFiE6ixWIMdWR20tvL2/FLPAO9LQE3HqpvIVPOLM2AW0LT9stHsSeOwaVI7impFAfaXxik4HwS5a8K2mNPdlbVdM3T5uD7zOFY09lRUTvc=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=orw5I/1LOWgBs/DPhDx2HXT+sg+lpipm3cwI8g/plLY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796262114126476.69659064350776; Thu, 3 Dec 2026 02:41:54 +0100 (CET)
Date: Thu, 03 Dec 2026 02:41:54 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "sashiko-reviews" <sashiko-reviews@lists.linux.dev>
Cc: "linux-mm" <linux-mm@kvack.org>, "Johannes Weiner" <hannes@cmpxchg.org>,
	"Michal Hocko" <mhocko@kernel.org>,
	"Roman Gushchin" <roman.gushchin@linux.dev>,
	"Shakeel Butt" <shakeel.butt@linux.dev>,
	"Muchun Song" <muchun.song@linux.dev>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"David Hildenbrand" <david@kernel.org>,
	"Pablo Neira Ayuso" <pablo@netfilter.org>,
	"Florian Westphal" <fw@strlen.de>, "Phil Sutter" <phil@nwl.cc>,
	"Shuah Khan" <shuah@kernel.org>, "Tejun Heo" <tj@kernel.org>,
	"Vladimir Davydov" <vdavydov.dev@gmail.com>,
	"Chris Down" <chris@chrisdown.name>,
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "mkoutny" <mkoutny@suse.com>
Message-ID: <1a23990b341.538cb63d694246.6721988007107514205@asgari.net>
In-Reply-To: <sashiko-outbox-217804@kernel.org>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-9-b9cc30819997@asgari.net> <sashiko-outbox-217804@kernel.org>
Subject: Re: [PATCH RFC nf-next 9/9] selftests: netfilter: exercise nfqueue
 memory accounting
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

Thanks for the review.

> Does queue.configure() fail with EOPNOTSUPP instead of skipping on 32-bit
> kernels?

Yes. On 32-bit, v1 returns EOPNOTSUPP for growth charged to a cgroup,
but the userspace test expects ENOMEM. My 32-bit run only exercised
KUnit. I'll update the userspace test to cover the behavior we settle
on for v2.

I'll also make the test skip when the kernel lacks the required
NFQUEUE or nftables support. For the cgroup cases, I'll check for a
usable delegated cgroup v2 subtree and share the setup and cleanup
between the two tests. I'll look at the existing Python netns and
kselftest helpers for that rewrite.

The reparenting case currently reuses the aggregate-limit case's
cgroup immediately after closing its queues. Queue destruction is
asynchronous, so that assumes the previous charges have gone away.
I'll give the two cases separate budgets.

Thanks,
Alireza




From:  <sashiko-bot@kernel.org>
To: "Alireza Asgari"<alireza@asgari.net>, <linux-mm@kvack.org>
Cc: "Johannes Weiner"<hannes@cmpxchg.org>, "Michal Hocko"<mhocko@kernel.org=
>, "Roman Gushchin"<roman.gushchin@linux.dev>, "Shakeel Butt"<shakeel.butt@=
linux.dev>, "Muchun Song"<muchun.song@linux.dev>, "Andrew Morton"<akpm@linu=
x-foundation.org>, "David Hildenbrand"<david@kernel.org>, "Pablo Neira Ayus=
o"<pablo@netfilter.org>, "Florian Westphal"<fw@strlen.de>, "Phil Sutter"<ph=
il@nwl.cc>, "Shuah Khan"<shuah@kernel.org>, "Tejun Heo"<tj@kernel.org>, "Vl=
adimir Davydov"<vdavydov.dev@gmail.com>, "Chris Down"<chris@chrisdown.name>=
, "Zhang Jiao"<zhangjiao2@cmss.chinamobile.com>, "Song Hu"<husong@kylinos.c=
n>, <mkoutny@suse.com>
Date: Mon, 16 Nov 2026 23:34:57 +0100
Subject: Re: [PATCH RFC nf-next 9/9] selftests: netfilter: exercise nfqueue=
 memory accounting

 > Thank you for your contribution! Sashiko AI review found 5 potential=20
 > issues to consider:=20
 > - [Medium] selftests: netfilter: missing kernel config skip checks in=20
 >  Traffic.__init__()=20
 > - [Medium] selftests: netfilter: broken cgroup v2 discovery and=20
 >  migration in reservation()=20
 > - [Medium] selftests: netfilter: unhandled EOPNOTSUPP on 32-bit kernels=
=20
 >  in reservation()=20
 > - [Low] selftests: netfilter: hand-rolled TAP runner and netns setup in=
=20
 >  main()=20
 > - [Low] selftests: netfilter: unrefunded queues before cgroup reuse in=
=20
 >  reservation()=20
 > --=20
 > =20
 > commit 4752a896acbd3189476bf1437e148eaf01569f85=20
 > Author: Alireza Asgari <alireza@asgari.net>=20
 > =20
 > selftests: netfilter: exercise nfqueue memory accounting=20
 > =20
 > This commit adds a raw-Netlink NFQUEUE selftest exercising packet memory=
=20
 > retention, resizing, payload replacement, segmentation, and cgroup v2 me=
mory=20
 > reservation accounting.=20
 > =20
 > > diff --git a/tools/testing/selftests/net/netfilter/nft_queue_memory.py=
 b/tools/testing/selftests/net/netfilter/nft_queue_memory.py=20
 > > new file mode 100755=20
 > > index 0000000000000..35ae4db09a484=20
 > > --- /dev/null=20
 > > +++ b/tools/testing/selftests/net/netfilter/nft_queue_memory.py=20
 > =20
 > [ ... ]=20
 > =20
 > > +    def stats(self):=20
 > > +        path =3D Path("/proc/self/net/netfilter/nfnetlink_queue")=20
 > > +        for line in path.read_text().splitlines():=20
 > > +            values =3D [int(value) for value in line.split()]=20
 > > +            if values[0] =3D=3D self.number:=20
 > > +                return values=20
 > > +        raise AssertionError("bound queue missing from procfs")=20
 > > +=20
 > > +=20
 > > +class Traffic:=20
 > > +    def __init__(self):=20
 > > +        self.rx =3D socket.socket(socket.AF_INET, socket.SOCK_DGRAM)=
=20
 > > +        self.rx.bind(("127.0.0.1", 0))=20
 > > +        self.destination =3D self.rx.getsockname()=20
 > > +        rules =3D f"""table ip nfq_memory {{=20
 > > + chain output {{=20
 > > +  type filter hook output priority 0; policy accept;=20
 > > +  udp dport {self.destination[1]} queue num 1=20
 > > + }}=20
 > > +}}=20
 > > +"""=20
 > > +        subprocess.run(["nft", "-f", "-"], input=3Drules, text=3DTrue=
, check=3DTrue)=20
 > =20
 > [Severity: Medium]=20
 > Does Traffic.__init__() fail with an unhandled CalledProcessError instea=
d of=20
 > skipping when the kernel lacks nftables or nft_queue support?=20
 > =20
 > main() instantiates Traffic() before the test loop without catching=20
 > subprocess.CalledProcessError, so a missing CONFIG_NF_TABLES,=20
 > CONFIG_NF_TABLES_IPV4, or CONFIG_NFT_QUEUE aborts the script with exit c=
ode 1=20
 > (and leaks self.rx because contextlib.closing() is never entered) rather=
 than=20
 > returning the kselftest skip code 4.  Likewise, if=20
 > CONFIG_NETFILTER_NETLINK_QUEUE or CONFIG_PROC_FS is disabled, Queue.__in=
it__(),=20
 > Queue.request(), or Queue.stats() raises OSError or TimeoutError, which =
main()=20
 > reports as test failures rather than skips.=20
 > =20
 > [ ... ]=20
 > =20
 > > +def reservation(traffic, parent):=20
 > > +    if not parent:=20
 > > +        return "supply --cgroup with a delegated cgroup v2 parent in =
a test guest"=20
 > > +    parent =3D Path(parent).resolve()=20
 > > +    check("memory" in (parent / "cgroup.subtree_control").read_text()=
.split(),=20
 > > +          "parent must already delegate the memory controller")=20
 > > +    membership =3D next(line[3:] for line in Path("/proc/self/cgroup"=
).read_text().splitlines()=20
 > > +                      if line.startswith("0::"))=20
 > > +    original =3D Path("/sys/fs/cgroup") / membership.lstrip("/")=20
 > > +    group =3D parent / f"nfq-memory-{os.getpid()}"=20
 > > +    group.mkdir()=20
 > > +    try:=20
 > > +        (group / "memory.max").write_text(str(64 << 20))=20
 > > +        (group / "cgroup.procs").write_text(str(os.getpid()))=20
 > =20
 > [Severity: Medium]=20
 > Can reservation() and reservation_startup() fail with EBUSY or StopItera=
tion,=20
 > and are they ever exercised by default kselftest runs?=20
 > =20
 > Standard kselftest runs do not pass --cgroup, and main() never probes=20
 > /sys/fs/cgroup by default, so both cgroup tests are unconditionally skip=
ped.=20
 > When --cgroup is passed and the test process starts inside that non-root=
=20
 > delegated parent cgroup (original =3D=3D parent), parent has memory enab=
led in=20
 > cgroup.subtree_control and a child directory (group), so migrating the p=
rocess=20
 > back to original / "cgroup.procs" while group still exists violates the =
cgroup=20
 > v2 no-internal-processes rule and fails with OSError(EBUSY), including i=
n the=20
 > finally block where it prevents group.rmdir() from running.=20
 > =20
 > In addition, check("memory" in ...) fails the test with AssertionError i=
nstead=20
 > of enabling +memory or skipping when the controller is not delegated,=20
 > next(... if line.startswith("0::")) raises an uncaught StopIteration if =
cgroup=20
 > v2 is not mounted, and original hardcodes /sys/fs/cgroup even when --cgr=
oup=20
 > points to a different mount point.=20
 > =20
 > > +        with contextlib.closing(Queue()) as queue:=20
 > > +            try:=20
 > > +                queue.configure(1 << 20, bind=3DTrue)=20
 > > +            except OSError as error:=20
 > > +                check(error.errno =3D=3D errno.ENOMEM, f"unexpected B=
IND refusal: {error}")=20
 > =20
 > [Severity: Medium]=20
 > Does queue.configure() fail with EOPNOTSUPP instead of skipping on 32-bi=
t=20
 > kernels?=20
 > =20
 > In mm/memcontrol.c, mem_cgroup_reservation_resize() returns -EOPNOTSUPP =
when=20
 > !IS_ENABLED(CONFIG_64BIT) and res->objcg is non-NULL during positive=20
 > reservation growth.  Because the script runs in an unshared network name=
space,=20
 > instance_create() initializes inst->memcg via mem_cgroup_reservation_ini=
t(),=20
 > causing reservation(), reservation_startup(), and any test started insid=
e a=20
 > non-root cgroup (such as a systemd slice) to raise OSError(EOPNOTSUPP) o=
n=20
 > 32-bit kernels and fail instead of skipping.=20
 > =20
 > [ ... ]=20
 > =20
 > > +            check(queues and refused is not None,=20
 > > +                  "expected successful queues followed by aggregate r=
efusal")=20
 > > +            queues[0].configure(0)=20
 > > +            refused.configure(4096, bind=3DTrue)=20
 > > +        # Reparent an occupied reservation, then grow and refund it i=
n its parent.=20
 > > +        (group / "cgroup.procs").write_text(str(os.getpid()))=20
 > > +        with contextlib.closing(Queue()) as queue:=20
 > > +            queue.configure(32, bind=3DTrue)=20
 > > +            (original / "cgroup.procs").write_text(str(os.getpid()))=
=20
 > > +            group.rmdir()=20
 > > +            queue.configure(64)=20
 > > +            queue.configure(0)=20
 > =20
 > [Severity: Low]=20
 > Does leaving the ExitStack block without calling configure(0) on queues[=
1:]=20
 > and refused leave 63 MiB charged to group when the reparenting test star=
ts?=20
 > =20
 > Closing a queue socket without shrinking its limit to 0 first defers=20
 > mem_cgroup_reservation_destroy() to instance_destroy_work() via=20
 > queue_rcu_work().  Until the RCU grace period and workqueue finish, 63 M=
iB of=20
 > the 64 MiB memory.max limit remains charged, which can cause the subsequ=
ent=20
 > queue.configure(32, bind=3DTrue) call (which uses GFP_NOWAIT try_charge(=
) without=20
 > draining remote per-CPU stock caches, especially on 64K-page kernels whe=
re=20
 > MEMCG_CHARGE_BATCH is 4 MiB) to fail with ENOMEM and causes group.rmdir(=
) to=20
 > reparent the dying queues alongside the 32-slot queue.  Calling configur=
e(0) on=20
 > each open queue before closing makes the refund synchronous.=20
 > =20
 > [ ... ]=20
 > =20
 > > +def main():=20
 > > +    parser =3D argparse.ArgumentParser(description=3D__doc__)=20
 > > +    parser.add_argument("--cgroup")=20
 > > +    parser.add_argument("--inside-netns", action=3D"store_true", help=
=3Dargparse.SUPPRESS)=20
 > > +    args =3D parser.parse_args()=20
 > > +    if not all(shutil.which(tool) for tool in ("nft", "ip", "unshare"=
)):=20
 > > +        print("1..0 # SKIP nft, ip and unshare are required")=20
 > > +        return 4=20
 > > +    if not args.inside_netns:=20
 > > +        probe =3D subprocess.run(["unshare", "-n", "true"], capture_o=
utput=3DTrue)=20
 > > +        if probe.returncode:=20
 > > +            print("1..0 # SKIP cannot create a network namespace")=20
 > > +            return 4=20
 > > +        return subprocess.call(["unshare", "-n", sys.executable,=20
 > > +                                str(Path(__file__).resolve()), "--ins=
ide-netns",=20
 > > +                                *(["--cgroup", args.cgroup] if args.c=
group else [])])=20
 > =20
 > [Severity: Low]=20
 > Could this test use the shared Python kselftest helpers in=20
 > tools/testing/selftests/net/lib/py/ (ksft.py and netns.py) and factor th=
e=20
 > duplicated cgroup setup in reservation() and reservation_startup() into =
a=20
 > shared helper?=20
 > =20
 > Using the shared harness avoids hand-rolling namespace creation and KTAP=
=20
 > formatting (where early skips omit the "TAP version 13" header and multi=
line=20
 > exception messages print without a "#" prefix).=20
 > =20
 > --=20
 > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261115-b4-nfqu=
eue-memory-accounting-v1-0-b9cc30819997@asgari.net?part=3D9=20
 >=20


