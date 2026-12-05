Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435142;
	b=G/6ecR3eh15bzHHz66eb2yT4gJ811ZKVMFyCm9LCOplPGiBCZyHNz7L+cNqRGkkfLUi8
	 XQqKo7AzVxGBBnhe837XmtSeXN5Z4zoCMMCWMh1WCUeYFSUTsFPLN9L1qtn41VgBaMsEd
	 +XehL3R/fsylFVX3FJn+tvdr1P/7rQvPRZME/B4FLWC6gFX681sKXDO7M9kOemeo6uPCr
	 GPufH1/mw/sCnnQpVOhfWUaWKtMpRzf56z2JW/5HqQD9STbZGmlR7AzNffzSxzIGhtaDS
	 GfAphwSZJ6AQWTpvkPnpRW/MWR2SSyxK/CqAhYY7FxLNnQbi+ZbHKASFBgecSw0mgVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435142;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type;
	bh=E2Bxf12fn4SgETCLpUoXsg6XUK6NiAvamQ1WWlsaYBM=;
	b=1py9BM/+DFmZEVXn3rjdBWUx/MU5EjO8PT4ISKew3kavc6Sv3UgO0ajAyObUqbsYGCD9
	 nDS1VS3mDd9xFLwwHqjUBHN+whJrDg+W13TkKJu/Uwf4YFZv3iDIX9p5KrY1Ecm9ukwoI
	 dvfEyHAwy8aFUMsiuwvd13rAOAPcOIbvVEcxtBjOho0BauEt+k+Q7mXosJ9bt+ViLmVDx
	 Oe0hwEIVtWHb8k6ke9nqUfWcoiJIVyFUPO49SWH2w4mE0Nz7QzxZ/gDqM/RObyy3uv1lA
	 i/PFSeH5kQsWL4JJ68MSxfAmvJofg0xN1vy2N/6xGtasQQJZKl9J94Nx5a7SJo6sQaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yMSTqCNu;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=nxAK3V7E;
	arc=none smtp.remote-ip=125.209.209.22
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F30606A32D
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 01:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F30606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yMSTqCNu;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=nxAK3V7E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435133;
	bh=oa33OIVw+JjGkPdNV52rapBD3TwVGxrIbZYC0QKHM0E=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=yMSTqCNu1qvAQG7+VbeiNuWBNFZcwQlFRIuFAOSfKCA0ky+seax6x3Lr/0qyXfUmz
	 eVILyzoLJijgZj+XwrLDcyAgrNQesmTBKoM8TcqddeMZMHepSkmBCGUKPSm586TZLI
	 WzogBv/+RBo8wfWjsk7XjzmpXsPwJCkYljgFiHS1C3AYXevKJT+OIibVTFAxM5S8sk
	 Z4auFhndkaXEFM6xRYp5VlK6ChHE4Sp07/n+U+kO7QktRpV/SU/ECv0Wob4oJZnphi
	 eDfadb80m8i2j3Fp7L8g5+8v7TimqajkdW/SlyWfoe3Ga4dnk2py9pq4Fke86Pr3gQ
	 V+nBWVGH75B0g==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id DoRUH1BUTru0xtWoJhzYAw
  for <sashiko-reviews@lists.linux.dev>;
  Sat, 05 Dec 2026 01:45:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435133; bh=oa33OIVw+JjGkPdNV52rapBD3TwVGxrIbZYC0QKHM0E=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=nxAK3V7ErxdTYuVx8+4FSPVWVGD4jaSoKcSxefvs74wtkg5y/YTrvKKP55q067J0s
	 Hk+9Cyq+EnCNff31pYWTtwkOct3/CNeDWeXCgIsKkxetpkoCjqp3KKrz2kF9B+vvgZ
	 Rkq+q1CDdKqFZngksY2+oE2ppl90BoZQTYqBiJBObp48JEmHFRBIjcZQssUaSH0sSx
	 jifjpkJAwHV76f8aBkz179kkbzkQFjfxf8XzDIRwZ2aOlai+DpeI118m4ci47pJucA
	 iS28BY+xvdoyYMfqAmIHt5J02KHDrXIuBLscWpiPZSiSZ1UrUgv8zUQQIk2ho3T9aP
	 nwy+h+VzmSc3w==
X-Session-ID: sdnautsmS8y+QX2mC28+nA
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 10:45:33 +0900
X-Works-Smtp-Source: sZYmFAMlFqJZ+HmqKqbZ+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id sdnautsmS8y+QX2mC28+nA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:45:33 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Tom Zanussi <zanussi@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] tracing: compare named histogram expressions recursively
In-Reply-To: <20261204104049.1216a2b7@gandalf.local.home>
References: <179633347054.69950.8886355849048927258@skku.edu>
 <20261204104049.1216a2b7@gandalf.local.home>
Message-ID: <179643157816.1720715.5946320154470436468@skku.edu>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============3765534211795678799=="

--===============3765534211795678799==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

On Fri, Dec 04, 2026 at 10:40:49AM -0500, Steven Rostedt wrote:
> Kernel stack size is a fixed limit and recursive functions must have a
> limiting field to make sure it can never exceed the expect call depth.
>
> How deep do you expect this to go? 2?

The reproducer is attached. It mounts tracefs at /trace, creates the two
named histogram triggers, and fires syscalls; it must be run as root.

parse_expr() limits expressions to three subexpressions, while modifiers and
aliases can add operand wrappers. I will add an explicit level argument in v4
and bound it using all operand-producing paths, with a test at the accepted
maximum and one beyond it.

--===============3765534211795678799==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="reproducer.c"
MIME-Version: 1.0

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <sched.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <unistd.h>

static void msg(const char *fmt, ...)
{
	char buf[1024];
	va_list ap;
	int n;

	va_start(ap, fmt);
	n = vsnprintf(buf, sizeof(buf), fmt, ap);
	va_end(ap);
	if (n > 0)
		write(STDOUT_FILENO, buf, n < (int)sizeof(buf) ? n : (int)sizeof(buf));
}

static int put(const char *path, const char *s)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);
	ssize_t n;
	int e;

	if (fd < 0) {
		msg("open %s: %s\n", path, strerror(errno));
		return -1;
	}
	n = write(fd, s, strlen(s));
	e = errno;
	msg("write %s => %zd/%zu errno=%d\n", path, n, strlen(s),
	    n < 0 ? e : 0);
	close(fd);
	errno = e;
	return n == (ssize_t)strlen(s) ? 0 : -1;
}

int main(void)
{
	char def[4096];
	size_t off;
	int i;

	mkdir("/trace", 0700);
	if (mount("tracefs", "/trace", "tracefs", 0, NULL) && errno != EBUSY) {
		msg("mount tracefs: %s\n", strerror(errno));
		return 1;
	}

	/* Put x far beyond an ordinary trace record, but within a valid
	 * synthetic event layout.  Static strings occupy 256 bytes each. */
	off = snprintf(def, sizeof(def), "s:histmatch_big ");
	for (i = 0; i < 63; i++)
		off += snprintf(def + off, sizeof(def) - off,
				"char[256] p%d; ", i);
	off += snprintf(def + off, sizeof(def) - off, "s64 x;\n");
	msg("synthetic definition bytes=%zu\n", off);
	if (put("/trace/dynamic_events", def))
		return 2;

	/* This trigger owns the named map and its expression tree. */
	if (put("/trace/events/synthetic/histmatch_big/trigger",
		"hist:name=histmatch_boom:keys=x+1\n"))
		return 3;

	/* id+2 has the same wrapper flags/size/signedness as x+1.  The
	 * buggy matcher ignores both expression trees, accepts this as the
	 * same histogram, and installs the first tree on sys_enter. */
	if (put("/trace/events/raw_syscalls/sys_enter/trigger",
		"hist:name=histmatch_boom:keys=id+2\n"))
		return 4;

	msg("second trigger installed; issuing syscalls\n");
	for (i = 0; i < 200000; i++) {
		syscall(SYS_getpid);
		if (!(i & 1023))
			sched_yield();
	}
	msg("survived syscall firing\n");
	return 0;
}

--===============3765534211795678799==--
