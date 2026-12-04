Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401833;
	b=R1Ye2Fb+we4pVERBOZFSdAqydYzeInZusxPqdRw1m+IsXLh3E9ltouxiB3XyhGda/4sT
	 v8Jwxduew5H+XGaceS3NR7pIbbADqgD80Me5lMRmeizrYYz9iYvR+xEok/Ym7upQqFERp
	 rtlTJYA+JQoJHKjmWqWFq470G7mZ6Ne8Qlot18mfODwWnB/Lr1SLm/0qIwTwJnc9U3lLh
	 oursqXoO+oAeR/JGhbC3pQUW0kxA6fGgqJPMTykM3Xtv369cJZpgZnwoXKwfNyBz0KFkr
	 xxfuxJB5tTNoaMAp5QOxLVAL1Gp2WTFwixIk4hjgqC07kVAqJARtC9pFOE0ezkrLD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kS8OiivIRff484yyQiiuoOH7SYFKqScSQTwKoZtOdqA=;
	b=HjWr9qY3YR6zS+3TmFUrRPvsbI/DnwVKJOJpmcChBlGTMhmE8Ao7yuaoze7j1/UFA2J6
	 sNYt8vouqYTbFs1vSEJNEV+DLHuvpq8oS9MSEWNPD7tY1lo7gTsj/EPdUqqQjYXXVXUHs
	 7e7WXpdyD5E8VG7Bb39cQVYeSqTdbPekevvrx5ahpaskS6aVpohjsa+1QAhMMBVb66l6a
	 XWk+TzaIJjcZ90+5lNjuU66S87uiSx/fLQ48aEmpq6wWTsa6L+y1mxszdoR30E3HnIGVY
	 20/TSl7OV0kSUbBTHn3aGX/+0XYmZMZ2sGGviyY2u3UGSgw6gPPViFaXKMbTfnrOr7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbxRSOBz;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E7A606A32D
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 16:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E7A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbxRSOBz
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so197685266b.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 08:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401831; x=1797006631; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kS8OiivIRff484yyQiiuoOH7SYFKqScSQTwKoZtOdqA=;
        b=FbxRSOBzNd7tZiBfBCtCl/wmG8c4jLrgktX+RCEedTJ/BMk+HflSEoHFbpXdi4tKnW
         dRkMKUOzqN3AJ3f49PIz7JofBCxGqguvBVErn5ZWyk5V0I9j3Ac8qqyQLA2bmisZ+wdQ
         x/T5PTmrFJ4hTIwYJpkG9RprrImjgJ7QaDt3ooSxQ3PhkFuzVQmsB5+uKX/F2R7i75Ju
         TnTpstQcfBxzovRJ6nEoBz6vPEjoeGeD52mbN3X0GIUpYEb39ozLNMhnzTkaZ0yGDBqe
         +rEuRLR8SIxxv3MIZvq579XyC7F1SK1Vb1ZN3cxBFOzenurvmJA+pDJ+jFxWczbZ3TDZ
         39ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401831; x=1797006631;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kS8OiivIRff484yyQiiuoOH7SYFKqScSQTwKoZtOdqA=;
        b=W2ZySU80pE5N5peM7PspY7Uig6rdU0WoFPWIXCI2/oeS+VGbdylGhcV4pU0PrGwqpF
         nsyg1mE5Df5FvIXXlB3w+oy76w4WZBCB6Hp4ryRU0h+G9sEGx4TXGjHEI/mazSSE04SZ
         g+mEM9w18j0/1fuACefSUKBft8+h20XcC904UKwC8BV9k1QzKppy/oFe9SvyBYgZrPJR
         5xF4NeCfg9crJFt6YbnUpk/1MeZyPZa0tcKbDuKPkDSOWnIifgCBJG9ZGaYfeMDiJ2fN
         b3anHH9QjNkcQCgI5mi3sCZWZNnmUzCdkT3ULPfBbzucAlTeN5gmb5OqxyIPc5X8e75i
         T8Rw==
X-Forwarded-Encrypted: i=1; AL+hErEq/iaGWXXwWnMM+q60aL59uq0hcZTa38yiy+QG9/JwZQOlMlcdr2DHQRwL1ZWXqO+Yb7z7a/e0z2sjQtENRcQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z/bA99zAGnI6EUCGuQnujJLS4dvJzIFKHsOqttTydocDuFZ46kg
	Gt+eiKQEdifbr/dDJ5URm6Rb98l0UwLDkF6KsO/usXPMZ6CX1ZH8F2sz
X-Gm-Gg: AZFdTZdqGaYnGXS8vJdJiWownZz79Qy5DCyac1kbqH1e8aMoPd5zJvLv55KLgeauweR
	4IwjTUB0D1HUW8R+X37HcUnfGrC8EqXECJOEVBPCdLPSv+zzFn4H3nD0ggw9aXpRW9a1iZAe2US
	yDzMHxnClP6hjLamH5babDQLLxNdUR5yBC0tsLgpFhy8xjTBsrczcQ5wUHlcyTTAekl9iqHL84T
	K9o5Tftrs7mNreSepSMNVAfZyeEdZIkhH9YjS/UYGC77OT3+huh6oAUddYk3VOL1gd8U8dviuuY
	Orw2Oa2EDZNqh8AMbwR5JJwpo7e5pZj1nWtYJ1eioyZZfRpvuI5WSigAaHdLnZUXbRSqKcw4ans
	qwjM4ZCIRCbQeIU4ENW//dfCj+s4UKxu1UsspgpAO18nJYvepyNxO21LSnbyhwDA8hssTnVLwzg
	5UVp/0BCdEwbdHu0PO5ei/5KhA/dneOi+Jzks1OT1Om37w1CRapD20whdmi3YlVQJZFEWsVB+Nj
	4Trk/bI1QTFNoPXqsfUPWfBEA9tr7zQdBaanTJO5x2F5us4B73Yfu5LEI97wMwIR42jyKkpx88l
	T9En8MucRaZbzuroDqmS8Wrr5AcvIp7IVrFMmrjPOeevgSG+cjq0
X-Received: by 2002:a17:907:7b99:b0:c52:6163:7068 with SMTP id a640c23a62f3a-c5262542f2fmr175143466b.33.1796401830916;
        Fri, 04 Dec 2026 08:30:30 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm137802966b.43.2026.12.04.08.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:30:30 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: jm5905938@gmail.com
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	bakshansky.lists@gmail.com,
	sashiko-reviews@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core counts
Date: Fri,  4 Dec 2026 19:30:12 +0300
Message-ID: <20261204163014.194618-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179640028245.321593.15348754128136494597.b4-reply@b4>
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com> <20261204155342.59512-1-asafbertizlioglu@gmail.com> <179640028245.321593.15348754128136494597.b4-reply@b4>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Dec 05, 2026 at 03:04:42AM +1100, Aveline Noir wrote:
> Yeah, KVM hides it. The kernel also counts the not-present CPUs when it
> detects a hypervisor, see acpi_is_processor_usable(). It doesn't detect
> TCG as one, so they're skipped like on bare metal.

You are right, I missed that. My KVM guest counted the disabled MADT
entries only because it detected a hypervisor.

With your command line and a 7.3.7 guest kernel, the unpatched driver
logs "platform coretemp.1: Adding Core 2 failed" and package 1 only has
Core 0. With this patch applied, package 1 has Core 0 and Core 1, and
nothing is logged. (TCG has no real sensor, so the reads return
-ENODATA; I only checked which sensors get created.)

On an Intel Core i7-14700F (one package, 8 P-cores and 12 E-cores) the
patched driver shows all 21 temperature inputs. 30 rounds of taking an
SMT pair (cpu2/cpu3) and an E-core (cpu16) offline and back, and 20
rmmod/insmod rounds, with a loop reading all coretemp sysfs files in
the background, gave no warnings in dmesg.

I used an LLM to help set up the QEMU test and draft this reply; I ran
the tests, checked the results and reviewed the change myself.

If v2 only changes the commit message, feel free to keep these:

Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Thanks,
Asaf
