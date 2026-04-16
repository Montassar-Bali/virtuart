<?php

namespace App\DataFixtures;

use App\Entity\ActivityModule;
use App\Entity\User;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Persistence\ObjectManager;
use Symfony\Component\PasswordHasher\Hasher\UserPasswordHasherInterface;

class AppFixtures extends Fixture
{
    public function __construct(
        private UserPasswordHasherInterface $passwordHasher,
    ) {
    }

    public function load(ObjectManager $manager): void
    {
        // ── Default Admin User (replaces init_db.sql INSERT) ──
        $admin = new User();
        $admin->setFirstName('System');
        $admin->setLastName('Admin');
        $admin->setEmail('admin@virtuarts.tn');
        $admin->setPassword($this->passwordHasher->hashPassword($admin, 'admin123'));
        $admin->setRole('ADMIN');
        $admin->setAge(30);
        $admin->setPoints(30);
        $admin->setLevel(2);
        $admin->setXp(50);
        $manager->persist($admin);

        // ── Default Supervisor ──
        $supervisor = new User();
        $supervisor->setFirstName('John');
        $supervisor->setLastName('Supervisor');
        $supervisor->setEmail('supervisor@virtuarts.tn');
        $supervisor->setPassword($this->passwordHasher->hashPassword($supervisor, 'super123'));
        $supervisor->setRole('SUPERVISEUR');
        $supervisor->setAge(35);
        $manager->persist($supervisor);

        // ── Default User ──
        $user = new User();
        $user->setFirstName('Jane');
        $user->setLastName('User');
        $user->setEmail('user@virtuarts.tn');
        $user->setPassword($this->passwordHasher->hashPassword($user, 'user123'));
        $user->setRole('USER');
        $user->setAge(20);
        $manager->persist($user);

        // ── Default Activity Modules (replaces init_db.sql INSERTs) ──
        $modules = [
            ['Drawing & Painting', '🎨', 'VirtuArts Team', 'ACTIVE'],
            ['Pixel Art & 3D', '🕹️', 'VirtuArts Team', 'ACTIVE'],
            ['Writing & Story', '📚', 'VirtuArts Team', 'ACTIVE'],
            ['Acoustic Music', '🎸', 'VirtuArts Team', 'ACTIVE'],
            ['Digital Production', '🎹', 'VirtuArts Team', 'ACTIVE'],
            ['Collaborative Story', '👥', 'VirtuArts Team', 'ACTIVE'],
            ['Artist Feed', '🏛️', 'VirtuArts Team', 'ACTIVE'],
        ];

        foreach ($modules as [$name, $emoji, $supervisorName, $status]) {
            $module = new ActivityModule();
            $module->setName($name);
            $module->setEmoji($emoji);
            $module->setSupervisorName($supervisorName);
            $module->setStatus($status);
            $manager->persist($module);
        }

        $manager->flush();
    }
}
