Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533790;
	b=BuDmTUCco/FJRvksXX5BKdGDVa8cUXDk9YkWMgA5KBpmpRSWQn29IsdlDTPpotaYLrOk
	 PnJC/HIAW3CKQpzs1qONIeaHsSyJo4JnYgItmiOQcJh9dg3cMnwLsMO0WG8MXdTaaRE5O
	 cUv7X2Rf+3l4N+wmdWWdpoDZFHpOmkXfLBCkmNWnD06InsDwVcASBs/UxBOkQewkEaQ0x
	 SApgM4j1Y0Sk8V37P799KhMoMI6wDTMJbfdbBpKiCoU2957bud34oeIPJvQGU0HuB1WyJ
	 iQK8y62UGm5GB3AvZf4qpUESAqMPmaLM2Mnxw73AaEQ89o4wMOi0RDiceq1Qf/4AiyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
	b=XBEL37iu2TSAZ0Dmjgz3hXzS1ijI3YjytBV6cjxuXDK/ndbE6ov5QpnfS7kFTg/I/qEE
	 wJPcS6gE6x/0sCOdAFh2YOa29LRgQr+5rEmn6/DyA+L7uE5vneUoiwrdaNJxPpcyR2ZF3
	 bXqgBHzwE3ugKh8vWaTJr9YQW8eKxOWP0F44pjhddGgLdiRmpnLGxhtkYTyEv9FPEWLTD
	 pol/AMzM5pEPOwoggAjATQbadg0KZwxiAzlwVIaKUR19Ft42zYGLUCRsscrNvCJ/4Wmu2
	 BRTZM/53QRlYQMOVwTxtOhbB/0cFwVsTRhWH9r38ej170LLB7KlXQqgJ2Vxtw8Mx5oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+VLKp6O;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9803606A33A
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 18:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9803606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+VLKp6O
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be4fea434bso1438263e87.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533788; x=1798138588; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=m+VLKp6OFdjLJf/NoYeMi6f2iDG27FNXRo7VAx5QhEtchIAS08f8tuSL7vlhtvZ7zr
         ssuIfNB1kyepw4Sk6UkVJIEEkpRrRvZbY/dNscoxOxGXylt48PQmjJUuyuhxdK/dHM1g
         mULgr2d+rOABZCXEXW/FnvudLBj6pUCNj9shGJaLPrx/4JuYlhgZeIcHJ2oFcdSkTGIp
         vBG135iQdg+PQYpvKdmm0/q4k8Cwnk3j9mzISO4HdEoXH2iZhJNnOgt4unwnn+WteZ5X
         plMdIHWcEdD/3umlU1rdf6t0oz2aHt6T4Z15E95m/8IUxBfojnr8/iQKUf9gPXJWH1n7
         OoDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533788; x=1798138588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=PB3/TebJyHoLi0OobPXRdPRF9ELYnW3rVYLNqeqvK+FTsmyPiPBGWHPBN2ILhjnld5
         FqW/bRNjhOUcWkktTNCpaXrDjUgqmFVZSIwlONi/GIZjtQzdbfEfxtRO9yESM5ciEjKT
         ygRRmo1T22mrZNCEfU0d9ZhnLJ7ytq1CoIkpBh/CMarl2KKPGzISN3JAoDECJw9V1OJU
         1BbMa+TcQxjuiD9qR/MLQWI7BWjhP6qdEZR4MdeFKjxfn1w57J33oxrr5VFmIQHzcauf
         8L+Gp5rzQTEWUdRxTCPSGSI/4FFResgOZB9xdhz2e57PDQ6IzuakwPsp3Y6pb3UQX50B
         UqHQ==
X-Gm-Message-State: AB4q+uE//ypXrsPnArmqtljG1QJMSOMoqfNokVQ9g4tkCH9Wir0XbWHh
	pVIqf3PLrum6wGLNo0zYUuW+NIyondg0o8rU8tc+t8wAzp341eKhNJXaa3oGtlG6
X-Gm-Gg: AZFdTZe6lI5Gxbpvj3C5PJ1g4XiBYouL7h3DRWGxCLoNCSFfoEFnkRvd5PWEmEgDXDc
	ie5K5DUbq+us7wawMw1Ggit3+LixDKokIl0qq2hguwawL7wq3GWDkrLQnFP5j77Tql1+MacHK7u
	JQ3QxM52ruvAOqWiHmZzSd49mkeRYtJClN/xy7mi2m05VtaIp1IXsy7jY385Eot2Ukt9hyK2i/C
	ztEZktTF2Jyr1lJHKQnq3kPJSAokQv0YGCOV8Wg8K/KrNa+vus3THLzc1J0x5qj7/MMAeuQq+LK
	wuOEtwAMtGXUNdlmMqbtuenCSWTM2CjZaJEpX+WJx0JKhw36SKXx6bcS6qVa7yxsDVXWoZhbYSl
	BAZz5BAATVTM8SsGVHPW39cCL1t30VGuJgU+FPgbqKhoWikUvn6ZNK+S0VzJae6J0uia8DBxLux
	ZDb9HPVy7ahamOKiHdvLfMoUB/ZBWqx1NZdh7gY64bcIuajeYPa6VvJUUhe71b+xckjNqnNP0QV
	9tb8sX5m9EugvKNf1VqLtS4fsUANje0piZlm7gDxKQVNL9hYOXnraC+bFYkhF09//QeCT3KHewj
	JOphOlEgfsQUJMVO7BrAgWysl9APU0n/g1nJUaUmDl+XyNYCN/I2jWxfPbElwRYn0H49/X0+L8s
	aW5QgbUVFeNVWdCNK5mkRLCR41Fo7jmKMDxNiTieQp2w=
X-Received: by 2002:a05:6512:686:b0:5c3:a802:4064 with SMTP id 2adb3069b0e04-5c555500034mr1052826e87.2.1797533787574;
        Thu, 17 Dec 2026 10:56:27 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c6a3sm1910378e87.54.2026.12.17.10.56.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 10:56:26 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: Re: [PATCH bpf-next v2 1/4] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Thu, 17 Dec 2026 19:56:22 +0100
Message-ID: <20261217185623.68554-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-274351@kernel.org>
References: <20261217015555.30191-1-od.bjerke@gmail.com> <20261217015555.30191-2-od.bjerke@gmail.com> <sashiko-outbox-274351@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 02:09:19 +0000, sashiko-bot@kernel.org wrote:
[ ... ]
>> +	rcu_read_lock();
>> +	for_each_thread(uprobe->link->task, t) {
>> +		struct mm_struct *t_mm = READ_ONCE(t->mm);
>> +
>> +		if (t_mm) {
>> +			ret = t_mm == mm;
>> +			break;
>> +		}
>> +	}
>> +	rcu_read_unlock();
>
> [Severity: Medium]
> Can this for_each_thread() scan turn uprobe_multi_link_filter() into an O(N)
> walk under global uprobe locks?
>
> Ptraced sub-threads do not autoreap in exit_notify(), so they stay on
> signal->thread_head as zombies with a NULL mm ahead of newer live threads
> appended by copy_process().  Once the leader exits, every call to
> uprobe_multi_link_filter() traverses all of those leading zombie threads.
>
> If a privileged tracer attaches a large pid-filtered uprobe_multi link to an
> unprivileged process on a shared library, that user can ptrace their own
> process, accumulate unreaped zombie threads up to RLIMIT_NPROC, and
> repeatedly mmap() the library.
>
> uprobe_mmap() calls filter_chain() for every uprobe on the inode under the
> global uprobes_mmap_hash(inode) mutex without calling cond_resched().  This
> turns each mmap() into an O(K * N) pointer chase that stalls mmap() and
> execve() on that library or hash-colliding inodes system-wide.

Without this patch, any user who can read a probed file can already
make a waiter wait for K * N steps, with N processes mapping it in a
loop, each holding the mutex for K. That takes no pid filter, ptrace
or exited leader, and without a filter each step is a breakpoint install,
which costs more than a filter call.

This patch makes that worse. The N zombies slow every mapping of the
library, by any process, not only the user's own: each holds the mutex
for K * N steps rather than K. M processes mapping it in a loop then
make each waiter wait for about M * K * N steps. Zombies count against
RLIMIT_NPROC until they're reaped, so a user limited to R tasks can make
others wait on the order of K * R^2 steps, rather than K * R. Not good.

I don't think v2 can go in as is; fixing this will take a v3.

Thanks,
Odin
