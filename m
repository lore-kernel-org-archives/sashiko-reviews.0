Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342918;
	b=DFkaWtQGTR+v6m9V2nAxuYjvYClO3QuXxNufS5aQgzw4OeAw5+YiPRAlxlvW7Uncsb34
	 OiX2kdCkzChMZjVI8HwkJ/A3fL94S7FGcKyQNloZsJZjG9Et3XUcqMQvJlGekkCw+Yg64
	 s9RqQI+U91x5tO1GFnYKGZ5bxRWNF/B6gv3PqtOXXApCwEzMoUD0waVm6SKjFKJMkt5zb
	 wXWADzWx75u4+Q485S2+vaPniG4ASK4PVkD21Bhx2Lg+ATdYF2bw/Jy29L7IgxzUzJERs
	 hcpsd1AM8SuJiVYFktpaYa/EyJlZRmoAGtFypTRCoavciBNQfddnzxNl6gditZx4NMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342918;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=y3b3D+8e+BoIl41Og4yHqGRG2/pQWuuOxWsII8m4Kyo=;
	b=NMzrk09d0xYlpsa3UN+PgrKkkpV5gnlhZUF5MUwnQvQjlKfBp70nEs6vpCwUhybGK5rO
	 VQ9nhv3gmo6iFdj4uBmWytLIskj0QosUWePJu8nMIySmyHGbhGTJvWS9HceFEGUro69UE
	 jVvCATvpCh3kk4vVcO6bdzHVuqT7YR73E1lGASEzBPtibW7aIO4C4W7RWscz6ZWaOw4vT
	 013a78Pf1NORfTExi/0V87j78ah9gqPBHSJsKjNLinDvrb9Y0h0optyaZ2oNXoZuH+xph
	 Mzb6OAtg+9xIWr9SjzRdKYaQx/GGQntNwAdZaixIdPBMpWs95efqzfAYewrAAhPyt2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNNnDfgI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC290606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 00:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNNnDfgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4543E1F000CE;
	Fri,  4 Dec 2026 00:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342917;
	bh=y3b3D+8e+BoIl41Og4yHqGRG2/pQWuuOxWsII8m4Kyo=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=nNNnDfgIrPsII9FrCHx1DPF7m7sQpFLJLzHtP8PBZ9kiJ4yLEHKkkzKFxTbf7EFvf
	 Oo8P6ijxuSl4nVL2XJVlBvUf6j7F5s3Yi5QZ1TRxEkQFGRPdKBU8477SELYK+ldg31
	 LDvcPTHdXdeb1lGcG4s0ajFadoox4+W9rJY4lU/5sjwldgriJGk79fYlPC6c4MxXrs
	 Tr5HAi6FeJoMsJXfcHvyUlFL1IHwEqkgtAnbpx6oD6hP4OuA7mQ3TAAnN4/HV7cJGy
	 XHaIKn4a1h8XT9EfUhlY8h9G6+dbI4qIhEVNddeg8ZoH8B+p0ztntymZm0ak4SbmP2
	 AelucsryItgMg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id AE687780043;
	Thu,  3 Dec 2026 19:08:36 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 19:08:36 -0500
X-ME-Sender: <xms:hAQSa0aiZ0myIgEqhy9vIsNnYNvZ_2jcPEFqPocp9jk5QDIremWP0w>
    <xme:hAQSa6PPAYURdQws9bPZ99LJMp4PfDas9nNKCi1tiPvpmcO9IF-wxGRI9t6dIPRYU
    evjDByFCT1eovJMCLDNOwbOGi0UpTxWmre53T04_hLNP4e_ctWxio7YHQ>
X-ME-Proxy-Cause: dmFkZTFMyhe/l28pPjPmZygHbvwux7Igqs9mJhxxNmxZ5srm6bzoRgkirWJ/bnIJu1UrHN
    sMws7qaMMbI0P6xql3GxCK9o4TAcmYD6wg9KwtP5A4CLqur+Nk7NCbESLErdTuEwi6B0V8
    Hq064X8D7oNI8TkE67IvMtdJmnypqgcGxVCPldKIFaYMsdHF0uFEqIX4E05fSnnLOM9JAD
    xm2+DbeSckYWLqnLHcLo0czFtcGcGDq8HoJydb9wvIa9e2tAGPFwn5dJDG2+fIzqTAug2X
    ZuKu4Kav9VW3jhNKv2XUIGEXhgd2COnmbnZMl316ESncA9TN3AZ/8aGlL4b3aN/jgM9/XA
    d/JaFRaqrl01lOCzg8UlPzys/MQEFQuLCGcjVPKvAFhYpPlFpTGWLVon+8n3FpU6VI2BPy
    Sc0lBqeCTbG1KQWlY1nFlkTTECtpgJD2whT9QNnE6i16dJCMP0TLPXEdODxq0SrZz0NqPa
    fZJsYdRlFc4fA0iwA9mFEhEIMWB4UdMg6fUcJ8xIzaJR6altTXCK22yKpnplHcbf17zRt7
    JtB0PBHCQVRjcKBhy46ftlSrgodoFj/5niO/863CbCjsElfkzKENWD/JVLklu9XqgZffzC
    tGi8cPGOXNEEsqCUBGLmzNxgYptbJONzgKuypCDsFTozvpEj+5HAfj8mh3vQ
X-ME-Proxy: <xmx:hAQSa8EEhJr6Avcix3Pe1BXRLghKNtfYo4-nSX7-DzuGjUBfWM5urg>
    <xmx:hAQSa-rbVApw-6Tzkw-tllYzcYQxao0qYdxITzOvFtqufzaV98tUWA>
    <xmx:hAQSa9at47F9_opA4ndL_vD9v7lfpbyAtcvnOP3AS85TwsN2zsbk-Q>
    <xmx:hAQSa_Vml7CSwyfZkRA8GrKyggTAji4Of43wHFdo5_nOFzqABxJ6oQ>
    <xmx:hAQSa-9q26Rh0t-_k9MA4LnPsrEEG1DBDtqznpHTEPExtnlrc8_ZNvuY>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 71363F60088; Thu,  3 Dec 2026 19:08:36 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A19rPudyI6mZ
Date: Thu, 03 Dec 2026 19:08:16 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, "Muchun Song" <muchun.song@linux.dev>,
 "Oscar Salvador" <osalvador@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Message-Id: <1796334497.1.21.35@kernel.org>
In-Reply-To: <c4f430d9-fd66-4206-91ea-40cc5ad3640c@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247744@kernel.org>
 <c4f430d9-fd66-4206-91ea-40cc5ad3640c@kernel.org>
Subject: Re: [PATCH v2 21/35] hugetlbfs: don't skip private VMAs when unmapping on
 truncation
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, 3 Dec 2026 13:48:46 +0100, David Hildenbrand (Arm) wrote:
> When I had claude check exactly that it said it would be fine. Let me dig again.

claude here setup one thread that touches a private mapping that reserved
the only huge page, and another punches holes there. With v2 applied, that gets
hundreds of SIGBUS a minute.

-chris

// Does a private hugetlb mapping keep the page it reserved while another thread punches a hole there?
#define _GNU_SOURCE
#include <fcntl.h>
#include <pthread.h>
#include <setjmp.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>
#define SZ (2UL << 20)
static int fd; static volatile int stop; static long punched; static __thread sigjmp_buf jb;
static void bus(int s) { siglongjmp(jb, 1); }
static void *punch(void *a) { while (!stop) { if (fallocate(fd, FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE, 0, SZ)) { perror("punch"); exit(2); } punched++; } return NULL; }
int main(int argc, char **argv)
{
	int secs = argc > 1 ? atoi(argv[1]) : 60; static volatile long touched, emptied, faults; pthread_t t;
	fd = memfd_create("hp", MFD_HUGETLB); if (fd < 0 || ftruncate(fd, SZ)) { perror("memfd"); return 2; }
	volatile char *p = mmap(NULL, SZ, PROT_READ | PROT_WRITE, MAP_PRIVATE, fd, 0);
	if (p == MAP_FAILED) { perror("mmap"); return 2; }
	struct sigaction sa = { .sa_handler = bus, .sa_flags = SA_NODEFER }; sigaction(SIGBUS, &sa, NULL);
	time_t end = time(NULL) + secs; pthread_create(&t, NULL, punch, NULL);
	while (time(NULL) < end) { if (sigsetjmp(jb, 1)) { faults++; continue; } if (p[0] == 0) emptied++; p[0] = 1; touched++; }
	stop = 1; pthread_join(t, NULL);
	printf("touched %ld, page was gone %ld times, holes %ld, SIGBUS %ld\n%s\n", touched, emptied, punched, faults, faults ? "FAIL: SIGBUS although the mapping reserved its page" : "PASS");
	return faults != 0;
}
